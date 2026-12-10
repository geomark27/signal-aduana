# 040 — Versión 0.4.0 y guía para publicar

**Fecha:** 2026-12-10
**Rama:** tarea/7.9-version-0-4-0 → develop
**Fase:** 7
**Ejecutor:** el orquestador (Opus 5.5) escribió la guía, el CHANGELOG y las entradas 039 y 040, sin
ejecutores. El autor crea la rama, sube la versión y hace los commits. Una vuelta.

## 1. Solicitud

Publicar los ajustes visuales de la 7.8 y que el Makefile deje más claros los pasos del release:
«me pierdo».

## 2. Motivación

| Problema | Daño real |
|---|---|
| Publicar son unos diez comandos en tres sitios (tarea, PR a `main`, tag) y nada decía en qué paso ibas | El autor se perdía. La 7.8 llegó a `main` (PR #48) sin la versión subida, sin CHANGELOG y sin bitácora |
| `make bump` exigía el árbol limpio | Cada versión necesitaba dos `make commit`, uno antes y otro después del bump |

## 3. Diseño técnico

- **`make publicar`** (`scripts/publicar.sh`) solo lee: trae `origin` y revisa cuatro pasos.
  1. La versión de `develop` es mayor que el último tag. Si no, mira la tarea en curso.
  2. `main` tiene todo lo de `develop`, y si hay un PR abierto, da su número.
  3. Existe el tag de la versión.
  4. El release está publicado y no en borrador, o cómo va el workflow.

  Marca ✓ lo hecho, ➜ el siguiente paso con sus **comandos exactos** y · lo que falta después. Sin
  `gh` sigue funcionando, con menos detalle. Se descartó un `make publicar` que lo hiciera todo
  solo: fusionar en `main` y crear el tag son decisiones del autor.
- **`make bump` ya no exige el árbol limpio**, solo que no haya conflictos de git. Sus cambios y el
  resto de la tarea van en un único `make commit`.
- **CHANGELOG `[Unreleased]`**: las líneas de la 7.8 (zoom, tableros, cabecera fija, pie y
  Preferencias), escritas para quien usa la app. Es *minor* (0.4.0) porque hay una función nueva,
  el zoom.
- **Entrada 039 retroactiva** de la 7.8, como la 032 de la 6.12.

## 4. Archivos

- `scripts/publicar.sh` (nuevo) y `Makefile` (atajo `publicar`).
- `scripts/bump.sh`: sin la exigencia del árbol limpio y con el encabezado al día.
- `CLAUDE.md`: «Publicar una versión» empieza por `make publicar`.
- `CHANGELOG.md`: notas de la 0.4.0. `Cargo.toml`, `Cargo.lock` y `tauri.conf.json` cambian con
  `make bump bump=minor`, que corre el autor.
- `docs/bitacora/fase-7/039-ajustes-visuales.md` y esta entrada; sección «Fase 7» en el índice.

## 5. Cómo verificar

Corrido por el orquestador: `bash -n` de los dos scripts, sin errores. `make publicar` sobre `main`,
con la 7.8 publicada en `main` y la versión todavía en 0.3.1, marcó como siguiente el paso 1
(«Subir la versión dentro de una tarea») y los pasos 2 a 4 como pendientes.
`bash scripts/verificar-bitacora.sh` sale con 0.

No se corrió: `make bump` sin el árbol limpio, porque modifica archivos; lo corre el autor.

## 6. Pendientes

- Publicar la 0.4.0: `make publicar` va diciendo cada paso.
- Comprobar en Windows que la 0.3.1 se actualiza sola a la 0.4.0 y que el zoom, los tableros y la
  cabecera fija se ven bien.
- Plan de la fase 7 (`docs/PLAN-FASE-7.md`): todavía no existe. La 7.8 y la 7.9 se adelantaron a
  pedido del autor.
