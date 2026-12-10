# Bitácora — Signal Aduana de escritorio

Una entrada por tarea: cada rama `tarea/N.M-<tema>` que llega a `develop` por PR. La entrada viaja
en el mismo commit que el cambio que describe y vive en la carpeta de su fase, `fase-N/` (la fase
agrupa tareas; no es una rama).

La historia y el porqué de cada decisión van aquí, no en comentarios del código.

## Índice

La numeración es global y correlativa: no se reinicia en cada fase, porque las entradas se citan
por número.

### Fases 1 a 3

Sin entradas: se hicieron antes de que existiera la bitácora. Su historia está en
`docs/PLAN-FASE-1.md` a `PLAN-FASE-3.md`.

### Fase 4 — Bandeja y avisos

| # | Tarea | Rama | Fecha | Resumen |
|---|---|---|---|---|
| [001](./fase-4/001-preferencias-avisos.md) | 4.1 Preferencias, resumen y avisos | `tarea/4.1-preferencias-avisos` | 2026-11-16 | Entrada retroactiva |
| [002](./fase-4/002-interfaz-preferencias.md) | 4.2 Interfaz de preferencias | `tarea/4.2-interfaz-preferencias` | 2026-11-16 | Entrada retroactiva |
| [003](./fase-4/003-normas.md) | 4.0 Normas de trabajo y bitácora | `tarea/4.0-normas` | 2026-11-16 | `CLAUDE.md`, bitácora, skill y configuración de `delegar` |
| [004](./fase-4/004-flujo-directo.md) | 4.0 Flujo directo `develop → tarea` | `tarea/4.0-flujo-directo` | 2026-11-16 | Sin rama de fase: cada tarea nace de `develop` y vuelve por un solo PR; normas y `delegar` ajustados |
| [005](./fase-4/005-monitor.md) | 4.3 Monitor: ciclo de lectura, tooltip y avisos | `tarea/4.3-monitor` | 2026-11-16 | `monitor::ciclo` sin Tauri, con `Salida` para el tooltip y las notificaciones; sin sesión, token rechazado y fallo de red probados con el simulado y `wiremock` |
| [006](./fase-4/006-bandeja.md) | 4.4 Bandeja, cierre a la bandeja, una instancia y arranque oculto | `tarea/4.4-bandeja` | 2026-11-16 | `src/escritorio.rs`: ícono con menú, cerrar la ventana la esconde según la preferencia, un segundo arranque trae la ventana al frente, `--oculto`; si la bandeja falla, la app sigue alcanzable |
| [007](./fase-4/007-integracion.md) | 4.5 Integración: monitor en marcha, avisos, inicio con Windows y ganchos de sesión | `tarea/4.5-integracion` | 2026-11-16 | `vigilancia.rs` (bucle de 15 min sin ciclos simultáneos) e `inicio.rs` (inicio con Windows según la preferencia; en simulado no toca el sistema); notificaciones reales, tooltip al cambiar de sesión y plugins `notification` y `autostart` |
| [008](./fase-4/008-guia-windows.md) | 4.6 Guía para compilar, instalar y probar en Windows | `tarea/4.6-guia-windows` | 2026-11-16 | `docs/COMPILAR-WINDOWS.md`: requisitos, instalador, SmartScreen, modo simulado y real, lista de comprobación en Windows, datos y desinstalación; lo no confirmable queda «a verificar» |
| [009](./fase-4/009-cierre-fase-4.md) | 4.7 Cierre de la fase 4 | `tarea/4.7-cierre-fase-4` | 2026-11-16 | Quita las marcas de conflicto que quedaron en este índice; `PLAN-FASE-4.md` con el reparto real (4.1 a 4.9), el estado y los pendientes; `Makefile` con los atajos del flujo para worktrees (`tarea`, `commit`, `ship`, `finish`, `prune`, `check`…) |
| [010](./fase-4/010-aviso-inicio.md) | 4.8 Aviso si falla «Iniciar con Windows» | `tarea/4.8-aviso-inicio` | 2026-11-16 | Si se pide activar el inicio con Windows y vuelve apagado, el panel de preferencias lo explica y sigue abierto; si cambia por dentro con la interfaz activa, aviso en `#notice` |
| [011](./fase-4/011-verificar-bitacora.md) | 4.9 Script que verifica la bitácora | `tarea/4.9-verificar-bitacora` | 2026-11-16 | `scripts/verificar-bitacora.sh`: enlaces del índice, entradas huérfanas, fase y secciones, numeración, marcas de conflicto y URLs o correos; solo lee, sale con 1 si algo falla |
| [012](./fase-4/012-formato-ui.md) | 4.10 Formato oficial de `ui/app.js` con Prettier | `tarea/4.10-formato-ui` | 2026-11-16 | `.prettierrc.json` (`tabWidth: 4`, reproduce el formato actual sin tocar el archivo), `.prettierignore` (Prettier solo sobre `ui/app.js`) y `make ui-format` / `make fmt-ui`, con la versión fijada; `ui-format` entra en `make check` |

### Fase 5 — Validar en Windows y cerrar deuda técnica

| # | Tarea | Rama | Fecha | Resumen |
|---|---|---|---|---|
| [013](./fase-5/013-plan-fase-5.md) | 5.0 Plan de la fase 5 y roadmap | `tarea/5.0-plan-fase-5` | 2026-11-17 | `ROADMAP.md` y `PLAN-FASE-5.md` registrados y aprobados; resumen semanal en el primer día laborable (decisión del autor); ejecutores mixtos (Sonnet para la 5.4 y la 5.5, opencode free para la 5.6); `delegar.json` apunta al plan de la fase 5 |
| [014](./fase-5/014-monitor-resiliente.md) | 5.5 El monitor sobrevive a un pánico del ciclo | `tarea/5.5-monitor-resiliente` | 2026-11-17 | `vigilancia::bucle`, que se prueba sin Tauri; cada ciclo corre bajo `catch_unwind`: un pánico se registra (mensaje recortado a 200), el tooltip pasa a «Error interno, se reintenta» y el bucle sigue; `monitor::texto_error_interno` |
| [015](./fase-5/015-preferencias-al-instante.md) | 5.6 Los cambios de preferencias llegan al monitor al instante | `tarea/5.6-preferencias-al-instante` | 2026-11-17 | `Preferencias::afecta_al_monitor` (avisos y feriados, no inicio ni bandeja); `guardar_preferencias` pide un ciclo con `pedir_ciclo` solo si cambió algo que usa el monitor |
| [016](./fase-5/016-glosario-ingles.md) | 5.9 Glosario español → inglés y regla de idioma | `tarea/5.9-glosario-ingles` | 2026-11-17 | `docs/GLOSARIO.md` (nombres nuevos por tarea, claves JSON/TOML, valores visibles que no cambian, colisiones resueltas); regla de idioma en `CLAUDE.md`; ola T (5.10 a 5.14, en serie) en el plan; códigos de error en inglés sin mostrarse, `--hidden` |
| [017](./fase-5/017-dominio-en-ingles.md) | 5.10 Dominio y paridad en inglés | `tarea/5.10-dominio-en-ingles` | 2026-11-17 | `src/dominio/` → `src/domain/` traducido; claves de la vista en inglés (`today`, `week`, `board`, `issues`, `byBoard`…) en Rust, `ui/app.js` y paridad; `tests/parity/` con los 31 casos regenerados (mismos valores); `tests/parity.rs`, `examples/dump_simulated.rs` |
| [018](./fase-5/018-jira-en-ingles.md) | 5.11 Jira en inglés | `tarea/5.11-jira-en-ingles` | 2026-11-17 | `src/jira/` traducido (`model.rs`, `simulated.rs`; `Issue`, `Worklog`, `User`, `Source`, `SimulatedJira`…); contrato `byKey`/`failed`/`name` en Rust y `ui/app.js`; volcados idénticos; glosario: `Estimate::Unset` y textos para quien programa en inglés |
| [019](./fase-5/019-base-en-ingles.md) | 5.12 Base de la app en inglés | `tarea/5.12-base-en-ingles` | 2026-11-17 | `AppError`/`AppResult` (JSON `{ code, message }`, códigos en inglés), `secret_store`, `auth`, `config`, `cache` (`Snapshot`), `session` (`AppState`, `SessionInfo`); `ui/app.js` deja de mostrar « [código]»; variantes `.simulated.` de config y caché |
| [020](./fase-5/020-escritorio-en-ingles.md) | 5.13 Escritorio y comandos en inglés | `tarea/5.13-escritorio-en-ingles` | 2026-11-17 | `commands`, `preferences`, `notifications`, `summary`, `monitor`, `watcher`, `desktop`, `autostart`, `lib` traducidos; 13 comandos y sus parámetros en inglés (comprobados contra `ui/app.js`); claves de preferencias, eventos `signal://refresh`/`preferences`, `preferences.toml`, `notifications.json`, `--hidden` |
| [021](./fase-5/021-interfaz-en-ingles.md) | 5.14 Interfaz en inglés y cierre de la traducción | `tarea/5.14-interfaz-en-ingles` | 2026-11-17 | `ui/app.js` (nombres, comentarios y consola; `vista` → `viewData`), `id`/`name`/`data-holiday` de `index.html`; textos para quien programa de `src/jira/`; 786 literales y 214 textos visibles idénticos; regla de idioma cerrada en `CLAUDE.md` |
| [022](./fase-5/022-guia-confirmada.md) | 5.7 Guía de Windows al día y segunda pasada | `tarea/5.7-guia-confirmada` | 2026-11-17 | Guía: `robocopy /MIR`, segunda pasada (5 puntos), inicio con Windows solo en modo real; plan y roadmap con la ola T; decisiones del autor: solo `.exe` NSIS como Nudge y desinstalación que conserva config, preferencias, token y caché (5.15); los «a verificar» siguen sin datos |
| [023](./fase-5/023-instalador-nsis.md) | 5.15 Instalador como Nudge: solo NSIS por usuario | `tarea/5.15-instalador-nsis` | 2026-11-17 | `tauri.conf.json`: solo `nsis`, `currentUser`, en español; `windows/hooks.nsh` borra al desinstalar (no al actualizar) avisos, `EBWebView` y `StartupApproved\Run`, y conserva config, preferencias, caché y token; guía sin MSI. Sin probar en Windows |
| [024](./fase-5/024-pruebas-avisos.md) | 5.4 Resumen semanal en el primer día laborable y pruebas | `tarea/5.4-pruebas-avisos` | 2026-11-17 | Entrada retroactiva (escrita en la 5.8; el PR #16 se fusionó sin ella): `primer_laborable` en el resumen y `decidir` lo usa en vez del lunes; 11 pruebas (una de `spent` sin efecto real) |
| [025](./fase-5/025-cierre-fase-5.md) | 5.8 Cierre de la fase 5 | `tarea/5.8-cierre-fase-5` | 2026-11-17 | «Estado al cierre» en el plan (13 tareas, PR #15 a #26, criterios con su estado real); roadmap: fase 5 hecha y pendientes de Windows heredados por la fase 6 |

### Fase 6 — Validar con el Jira real

| # | Tarea | Rama | Fecha | Resumen |
|---|---|---|---|---|
| [026](./fase-6/026-plan-fase-6.md) | 6.0 Plan de la fase 6 | `tarea/6.0-plan-fase-6` | 2026-11-18 | `PLAN-FASE-6.md`: reglas de datos reales (el autor prueba y reporta formas anonimizadas), 6.H heredado de Windows, 6.1 a 6.5 con lo que mirar en el cliente real, 6.7 diagnóstico anónimo (aprobada); decisiones: respaldo por palabras para PR, ids de campos fijos; Tecnología ya autorizó los tokens; `delegar.json` al plan nuevo |
| [027](./fase-6/027-diagnostico-anonimo.md) | 6.7 Diagnóstico anónimo | `tarea/6.7-diagnostico-anonimo` | 2026-11-18 | Comando `build_diagnostics`: recorre la carga con la sesión activa y devuelve JSON sin valores de Jira (pasos con tiempos y errores, conteos, `prMode`, forma de cada campo de `jira::FIELDS`); mensajes de error anonimizados (`[sitio]`, `[correo]`, `[persona]`, `ISSUE-N`, …); sección «Diagnóstico» en Preferencias con «Copiar». Sin probar en la app ni con Jira real |
| [028](./fase-6/028-release.md) | 6.8 Flujo de release | `tarea/6.8-release` | 2026-11-18 | `make bump` (en una tarea: versión en `Cargo.toml`, `Cargo.lock` y `tauri.conf.json`; `[Unreleased]` del `CHANGELOG.md` a la versión) y `make release` (solo pone el tag en `origin/main` tras `make promote` y crea el borrador); workflow de Actions en Windows que adjunta el NSIS sin firmar con nombre fijo y publica; sin actualizador; repo público por decisión del autor. Workflow sin probar |
| [029](./fase-6/029-version-0-1-0.md) | 6.9 Versión 0.1.0 | `tarea/6.9-version-0-1-0` | 2026-11-18 | `make bump ver=0.1.0`: `[Unreleased]` del CHANGELOG pasa a `[0.1.0]` con sus enlaces (sin cambiar el número); el ejemplo `tema=version-X.Y.Z` (rechazado por `make tarea`) pasa a `version-X-Y-Z` en `CLAUDE.md` y `bump.sh`; correcciones de la fase desde la 6.10. Falta `make promote` y `make release` |
| [030](./fase-6/030-componente-lista.md) | 6.10 Componente Lista | `tarea/6.10-componente-lista` | 2026-11-18 | `renderList(id, cfg)` único para la tabla de tareas y Señales: búsqueda sin tildes, filtros con conteo (estado, documento o severidad), filas por página recordadas y un solo paginado; sin cambios de reglas ni de diseño; plan con la ola E (propuesta A). Sin ver en la app |
| [031](./fase-6/031-pestanas.md) | 6.11 Pestañas (propuesta A) | `tarea/6.11-pestanas` | 2026-11-18 | Barra fija con semana, tableros y pestañas Resumen · Tareas · Señales · Despliegues (accesibles, con contadores y recordadas); Tareas con selector de vista; Despliegues con lista propia (`renderList("d")`); navegación desde indicadores, tableros y señales; sin paneles plegables ni cambios de reglas. Sin ver en la app |
| [032](./fase-6/032-version-0-2-0.md) | 6.12 Versión 0.2.0 | `tarea/6.12-version-0-2-0` | 2026-11-18 | Entrada retroactiva (escrita en la 6.13; el PR #37 se fusionó sin ella): `make bump bump=minor`, segunda promoción (PR #38) y release v0.2.0 con el rediseño (workflow 8 min 3 s); antes, `make release bump=minor` se detuvo con «v0.1.0 ya existe» |
| [033](./fase-6/033-actualizador.md) | 6.13 Actualizador automático | `tarea/6.13-actualizador` | 2026-11-18 | `tauri-plugin-updater`: `check_update`, `install_update` y chequeo de fondo (60 s y cada 6 h; nada en simulado); firma con `TAURI_SIGNING_PRIVATE_KEY`, `latest.json` en el release, `make updater-key`; `make release` exige la llave y rechaza `bump=`/`ver=`; barra «Actualizar ahora» y sección en Preferencias. Sin probar de extremo a extremo |
| [034](./fase-6/034-version-0-3-0.md) | 6.14 Versión 0.3.0 | `tarea/6.14-version-0-3-0` | 2026-11-18 | `make bump bump=minor` (0.2.0 → 0.3.0) y llave del actualizador (`make updater-key`, corrida por el autor): pública en `tauri.conf.json`, secreto en GitHub; primer release firmado con `latest.json`. Actualización automática sin probar hasta la 0.3.1 |
| [035](./fase-6/035-llave-actualizador.md) | 6.15 Llave del actualizador | `tarea/6.15-llave-actualizador` | 2026-11-18 | `make updater-key` (corrido por el autor) tras fusionarse la 6.14 sin llave: pública en `tauri.conf.json`, secreto `TAURI_SIGNING_PRIVATE_KEY` en GitHub; nota con fecha en la 034; luego promoción y release v0.3.0 |
| [036](./fase-6/036-docs-fase-6.md) | 6.16 Documentos de la fase 6 al día | `tarea/6.16-docs-fase-6` | 2026-12-10 | Fila 027 del índice reparada (rama y nombres entre comillas invertidas perdidos en el commit de la 6.7); `PLAN-FASE-6.md` con la 6.15 y la 6.16 en el mapa, el actualizador fuera de «No entra», correcciones desde la 6.17 y la sección «Siguiente paso» (ola A con el diagnóstico, 0.3.1 como primera corrección) |
| [037](./fase-6/037-flujo-sin-worktree.md) | 6.17 Flujo sin worktree | `tarea/6.17-flujo-sin-worktree` | 2026-12-10 | Regla del autor: worktrees solo con varios agentes en paralelo. `make tarea` crea la rama en la carpeta principal (`wt=1`: worktree como antes); `make finish` cierra con o sin worktree y vuelve a `develop`; ambos exigen la carpeta principal y `develop` igual a `origin/develop` (el desvío de la 6.16); `CLAUDE.md` y plan al día, correcciones desde la 6.18. Probado en un clon desechable |
| [038](./fase-6/038-cierre-fase-6.md) | 6.18 Cierre de la fase 6 y versión 0.3.1 | `tarea/6.18-cierre-fase-6` | 2026-12-10 | El autor reporta que todo coincide con su Jira real, sin hallazgos (sin registro punto por punto); «Estado al cierre» en el plan, fase 6 hecha en el roadmap; `make bump bump=patch` a 0.3.1, versión de mantenimiento para probar la actualización automática. Esa prueba queda pendiente en Windows |

### Fase 7 — Distribución y mantenimiento

| # | Tarea | Rama | Fecha | Resumen |
|---|---|---|---|---|
| [039](./fase-7/039-ajustes-visuales.md) | 7.8 Ajustes visuales | `tarea/7.8-ajustes-visuales` | 2026-12-10 | Entrada retroactiva (escrita en la 7.9). Tableros en una fila con «+N más»; pie de una línea con «¿Cómo se calcula?»; cabecera, semana, tableros y pestañas fijos (`.appbar`, `setMain`); Preferencias en dos columnas con zoom nativo de 80 a 150 % (`spe.zoom`, Ctrl +/−/0 y rueda). Sonnet 5.5, una vuelta |
| [040](./fase-7/040-version-0-4-0.md) | 7.9 Versión 0.4.0 y guía para publicar | `tarea/7.9-version-0-4-0` | 2026-12-10 | `make publicar`: guía de solo lectura que marca los pasos hechos y el siguiente comando exacto; `make bump` ya no exige el árbol limpio; CHANGELOG de la 0.4.0 con los ajustes visuales |

## Formato de cada entrada

Archivo `fase-N/NNN-<tema>.md`: `N` es la fase, `NNN` el número correlativo global de tres dígitos
y el tema, el de la rama sin el `N.M-`. La primera entrada de una fase crea su carpeta y su
sección en el índice. Encabezado y secciones obligatorias:

```markdown
# NNN — Título corto

**Fecha:** AAAA-MM-DD
**Rama:** tarea/N.M-<tema> → develop
**Fase:** N
**Ejecutor:** modelo(s) que hicieron la tarea y vueltas de corrección (o «orquestador»)

## 1. Solicitud
Qué se pidió, en lenguaje natural.

## 2. Motivación
Por qué hacía falta. Problema → daño real si no se hace.

## 3. Diseño técnico
Decisiones tomadas y sus razones, incluidas las alternativas descartadas y las decisiones
que tomó el autor (indicarlo).

## 4. Archivos
Cada archivo tocado con una línea sobre su cambio.

## 5. Cómo verificar
Comandos concretos. Distingue los que se corrieron de los que no.

## 6. Pendientes
Lo que quedó fuera o se descubrió en el camino. Omitir si no hay.
```

## Reglas

- La fase del encabezado y la carpeta coinciden.
- Una entrada de una tarea ya fusionada **no se reescribe**. Solo admite notas aclaratorias al
  final, con fecha. Lo nuevo va en la entrada de la tarea nueva.
- **Hechos, no intenciones**: no se anota como hecho lo que no se verificó; si algo no se probó
  (por ejemplo, contra el Jira real o en Windows), se dice en Pendientes.
- **Una rama = una entrada = un dueño**: la escribe el orquestador a partir de los
  `DEVLOG CONTRIBUTION` de los ejecutores.
- Sin datos reales: ni tokens, ni contraseñas, ni URLs o correos de instancias, ni datos de
  personas o clientes.
- Español, directo y concreto: «la semana anterior sin feriados tenía meta 0», no «se corrigió un
  error».
