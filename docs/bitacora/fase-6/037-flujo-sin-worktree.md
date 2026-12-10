# 037 — Flujo sin worktree para tareas de un solo agente

**Fecha:** 2026-12-10
**Rama:** tarea/6.17-flujo-sin-worktree → develop
**Fase:** 6
**Ejecutor:** orquestador (Opus 5.5), a pedido del autor («hazlo tú»), sin ejecutores. Una vuelta, más
una corrección del mensaje de cierre de `make finish` encontrada en las pruebas.

## 1. Solicitud

Al cerrar la 6.16, el autor pidió dejar todo sincronizado, volver a la carpeta principal y cambiar
la regla: **los worktrees solo se usan cuando hay muchos agentes trabajando a la vez; una tarea de un
solo agente no los necesita.** Aprobó hacerlo en una tarea, sin worktree.

## 2. Motivación

| Problema | Daño real |
|---|---|
| `make tarea` siempre creaba un worktree y `make finish` lo exigía | Una tarea de un solo agente (como la 6.16, solo documentos) cargaba un worktree, un cambio de carpeta y un cierre extra sin ganar nada |
| El `develop` local apuntaba a la fusión `develop → main` del PR #42, no a `origin/develop`, y `make sync` no lo detectaba porque el remoto no tenía nada nuevo | La rama de la 6.16 nació con tres fusiones de más, `make commit` se negó («la tarea lleva 4 commits») y `make finish` habría fallado; hizo falta corregirlo a mano |

## 3. Diseño técnico

- **`make tarea`** crea la rama en la carpeta principal, con `git switch -c` desde `develop`. Con
  `wt=1` hace lo de antes: un worktree `.worktrees/N.M`, para las olas en paralelo. Se descartó dejar
  el worktree por defecto y agregar una opción para la carpeta principal, porque el autor pidió lo
  contrario como regla general.
  - Sin `wt=1` exige estar en la carpeta principal y con el árbol limpio, porque cambia de rama allí.
  - En los dos modos rechaza un número de tarea que ya tenga rama local (`tarea/N.M-*`). Antes solo
    se veía si existía el worktree.
- **`develop` igual a `origin/develop`** (`GUARD_BASE_IGUAL`), tras `sync` y antes de crear la rama.
  Si no coinciden, se detiene y explica cómo dejarlo igual. No lo corrige solo, porque podría haber
  trabajo propio en `develop`.
- **`make finish`**, siempre desde la carpeta principal (`GUARD_PRINCIPAL`):
  - con worktree, hace lo de antes;
  - sin worktree, busca la única rama `tarea/N.M-*`, comprueba que esté fusionada en
    `origin/develop` y, si es la rama actual y no tiene cambios, vuelve a `develop`. Luego `sync` y
    `git branch -d`.
  - La comprobación de «fusionada» se hace antes de tocar nada.
- **`CLAUDE.md`** recoge la regla con fecha. El flujo de ramas y los atajos describen primero el caso
  de un agente, y después el de la ola con `wt=1`.
- **Memoria de Claude.** La nota de ramas, que todavía hablaba de ramas por fase, se reemplazó por
  esta regla. Está fuera del repositorio.

## 4. Archivos

- `Makefile`: comentario de cabecera, `GUARD_PRINCIPAL` y `GUARD_BASE_IGUAL`, `tarea` (modo carpeta
  principal y `wt=1`), descripción de `worktrees` y `finish` (con y sin worktree).
- `CLAUDE.md`: «Flujo de ramas» y «Atajos de make».
- `docs/PLAN-FASE-6.md`: la 6.17 en el mapa y en la ola E; las correcciones empiezan en la 6.18.
- `docs/bitacora/README.md` (fila) y esta entrada.

## 5. Cómo verificar

Corrido por el orquestador en un clon desechable con un `origin` local (repositorio bare en el
scratchpad), sin tocar el repositorio real ni GitHub:

| Caso | Resultado |
|---|---|
| `make tarea n=9.1 tema=a` en la carpeta principal | rama creada allí, sin worktree |
| mismo número con otro tema | `✗ ya hay una rama de la tarea 9.1` |
| `develop` con un commit que el remoto no tiene | `✗ develop local no coincide con origin/develop …` |
| árbol con un archivo sin seguimiento | `✗ hay cambios sin commitear en la carpeta principal` |
| `make tarea` desde dentro de un worktree | `✗ esto se corre desde la carpeta principal` |
| `make finish` sin fusionar | `✗ '…' no está fusionada en origin/develop` |
| `make finish` con cambios en la rama | `✗ hay cambios sin commitear en …` |
| `make finish` tras fusionar en el remoto | vuelve a `develop`, igual a `origin/develop`, y borra la rama |
| `make tarea … wt=1` y `make finish` | worktree creado y luego retirado, con su rama |

También `make help` muestra las descripciones nuevas y `bash scripts/verificar-bitacora.sh` sale con 0.
`make check` no se corrió: no cambia código de la app.

## 6. Pendientes

- Las skills `delegar` (global) y `.claude/delegar.json` no mencionan worktrees para tareas sueltas.
  Si la skill crea worktrees para una ola de un solo ejecutor, manda esta regla (`CLAUDE.md`).
- La carpeta `.worktrees/_delegar` sigue en la carpeta principal: no se tocó.
