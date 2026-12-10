# 038 — Cierre de la fase 6 y versión 0.3.1

**Fecha:** 2026-12-10
**Rama:** tarea/6.18-cierre-fase-6 → develop
**Fase:** 6
**Ejecutor:** el orquestador (Opus 5.5) escribió el cierre y el CHANGELOG. El autor corre
`make commit`, `make bump bump=patch` y la publicación. Los commits los hace solo el autor (lo
recordó en esta tarea, cuando el sistema de permisos negó un commit local del orquestador para poder
correr `make bump`). Una vuelta.

## 1. Solicitud

El autor probó la app con su Jira real y reportó que **todo funciona bien**. Aprobó cerrar la fase 6
y publicar la 0.3.1 para probar la actualización automática.

## 2. Motivación

| Problema | Daño real |
|---|---|
| La fase 6 seguía «en curso» en el plan y en el roadmap aunque las pruebas reales ya estaban hechas | El estado del proyecto no reflejaba lo que se sabe; no se podía empezar la fase 7 con el plan al día |
| El actualizador nunca se había probado de extremo a extremo (entradas 033 a 035) | No se sabe si una versión instalada se actualiza sola; sin una versión siguiente a la 0.3.0, no hay cómo probarlo |

## 3. Diseño técnico

- **Una sola tarea para el cierre y la 0.3.1**, en lugar de dos (6.18 cierre y 6.19 versión, como
  se le propuso al autor). La 0.3.1 no cambia la app y separarla solo sumaba otro PR. Con eso queda
  libre la 6.19.
- **El cierre registra el reporte del autor tal como lo dio**: todo coincide, sin hallazgos, sin el
  registro punto por punto. Los criterios 1 y 2 quedan en «Sí, según el reporte del autor» y el 3, en
  «Parcial», como en el cierre de la fase 5. No se inventan números que no se reportaron.
- **CHANGELOG**: una línea en *Cambiado* que dice que la 0.3.1 es de mantenimiento, sin cambios en la
  app. `make bump` se niega con `[Unreleased]` vacío, y el release usa esa sección como notas.
- **Versión**: `make bump bump=patch` (0.3.0 → 0.3.1) lo corre el autor tras un primer `make commit`.
  El segundo `make commit` enmienda el mismo commit, porque todavía no se subió.

## 4. Archivos

- `docs/PLAN-FASE-6.md`: estado del encabezado, fila 6.18 en el mapa y «Estado al cierre» (tareas
  con PR y entrada, reporte del autor, criterios, decisiones sin uso y pendientes para la fase 7).
- `docs/ROADMAP.md`: la fase 6, hecha el 2026-12-10, y el párrafo de «Dónde estamos».
- `CHANGELOG.md`: la línea de la 0.3.1 en `[Unreleased]`.
- `Cargo.toml`, `Cargo.lock` y `tauri.conf.json`: versión 0.3.1, con `make bump` (lo corre el autor).
- `docs/bitacora/README.md` (fila) y esta entrada.

## 5. Cómo verificar

Corrido por el orquestador:

```bash
bash scripts/verificar-bitacora.sh        # sale con 0
DRY_RUN=1 make bump bump=patch            # se negó: «hay cambios sin commitear» (lo esperado antes del commit)
```

Lo corre el autor: `make commit`, `make bump bump=patch` y `make commit`. Luego `make version` debe
mostrar 0.3.1, y siguen `make ship`, `make finish n=6.18`, `make promote` y `make release`. Las
pruebas de Rust no se corrieron porque no cambia código.

## 6. Pendientes

- **Probar la actualización 0.3.0 → 0.3.1 en Windows**: la barra, el aviso, «Actualizar ahora» y que
  se conservan la configuración, las preferencias, la caché y el token.
- Respaldar la llave del actualizador, si aún no se hizo.
- Plan de la fase 7.
