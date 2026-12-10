# 036 — Documentos de la fase 6 al día

**Fecha:** 2026-12-10
**Rama:** tarea/6.16-docs-fase-6 → develop
**Fase:** 6
**Ejecutor:** orquestador (Opus 5.5), sin ejecutores. Las tablas compartidas (índice y plan) las
escribe solo el orquestador. Una vuelta.

## 1. Solicitud

El autor preguntó qué seguía en la fase 6. En la revisión salieron dos problemas de documentos, y
el autor pidió preparar la tarea 6.16 para corregirlos y dejar escrito el siguiente paso.

## 2. Motivación

| Problema | Daño real |
|---|---|
| La fila 027 del índice perdió la rama y todo lo que iba entre comillas invertidas desde el commit de la 6.7 (se leía «Comando : recorre…», «conteos, , forma…») | El índice no decía qué comando ni qué marcadores trajo la 6.7, ni en qué rama se hizo |
| `PLAN-FASE-6.md` no tenía la 6.15 en el mapa y seguía diciendo que las correcciones empiezan en el «primer número libre» después de la 6.11 | Riesgo de repetir un número de tarea; el plan no decía qué sigue tras la v0.3.0 |
| «No entra» todavía excluía el actualizador, que se adelantó en la 6.13 | El plan contradecía lo hecho |

## 3. Diseño técnico

- **Fila 027 rehecha a partir de la entrada 027**, sin agregar nada que la entrada no diga:
  `build_diagnostics`, `prMode`, `jira::FIELDS` y los marcadores `[sitio]`, `[correo]`, `[persona]`
  e `ISSUE-N`. La entrada 027 no se toca: solo estaba rota la fila del índice. La causa más probable
  es que las comillas invertidas se interpretaron en la shell al escribir la fila; no se comprobó.
- **Plan:**
  - filas 6.15 y 6.16 en el mapa;
  - «No entra» deja fuera solo la firma de código y la 1.0.0;
  - la próxima corrección después de la 6.6 es la 6.17;
  - en la ola E, las notas de la 6.15 y la 6.16;
  - una sección nueva, «Siguiente paso (al 2026-12-10)»: preparación (instalar la 0.3.0 y respaldar
    la llave), 6.H, ola A con la salida del diagnóstico revisada antes de pegarla, y ola C, donde la
    primera corrección publicada como 0.3.1 sirve para probar el actualizador de extremo a extremo.
- **Lo que no decidió el autor queda marcado así.** Publicar una 0.3.1 de mantenimiento si la ola A
  no deja hallazgos es una propuesta del orquestador, pendiente de su decisión.
- El roadmap ya registra lo adelantado de la fase 7 (6.8 y 6.13) y no cambia.

## 4. Archivos

- `docs/bitacora/README.md`: fila 027 reparada y fila 036.
- `docs/PLAN-FASE-6.md`: mapa, numeración, «No entra», ola E y «Siguiente paso».
- `docs/bitacora/fase-6/036-docs-fase-6.md`: esta entrada.

Sin cambios de código.

## 5. Cómo verificar

Corrido por el orquestador:

```bash
bash scripts/verificar-bitacora.sh   # sale con 0
git diff --stat develop              # solo los tres archivos de arriba
```

`make check` no se corrió: la tarea no toca código. Lo corre el autor antes de `make commit` si
quiere la comprobación completa.

## 6. Pendientes

- **Decisión del autor:** si se publica una 0.3.1 de mantenimiento cuando la ola A no deja hallazgos.
- Lo de «Siguiente paso» en el plan: instalar la 0.3.0, respaldar la llave, 6.H y ola A (autor, en
  Windows).
