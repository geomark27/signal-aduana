# CLAUDE.md

Guía para Claude Code al trabajar en este repositorio. Las normas de aquí mandan sobre
las skills genéricas (`delegar`, `devlog`) dentro de este repo.

## Qué es

**Signal Aduana de escritorio**: app de Windows 10/11 hecha con **Tauri v2 + Rust** que muestra
las horas, tareas y estados de Jira de la persona por semana y por tablero. La interfaz es
HTML/CSS/JS sin framework (`ui/`); Rust es el backend (sesión, cliente de Jira, cálculos,
preferencias, avisos). El estado y las decisiones de cada fase están en `docs/PLAN-FASE-N.md`:
léelo antes de empezar una tarea.

```
src/domain/         Cálculos (semanas, horas, feriados, vista). La interfaz solo dibuja.
src/jira/           Cliente de Jira/Confluence: http real, simulado y operaciones de alto nivel
src/                auth, secret_store (credenciales), config, cache, session, error,
                    preferences, notifications, summary, monitor, watcher, desktop,
                    autostart, commands (comandos de Tauri), lib, main
ui/                 index.html, app.js, styles.css (CSP: sin scripts ni manejadores en línea)
examples/           dump_simulated (volcado para la paridad)
tests/parity/       Casos de paridad del dominio (entradas y salidas esperadas); tests/parity.rs los corre
docs/               PLAN-FASE-N.md y bitácora (docs/bitacora/)
```

## Comandos

Usa siempre la toolchain de rustup: `export PATH="$HOME/.cargo/bin:$PATH"` (el `rustc` de
`/usr/bin` es viejo).

```bash
cargo test                      # pruebas
cargo clippy --all-targets      # sin advertencias
cargo build
node --check ui/app.js          # sintaxis de la interfaz
make ui-format                  # ui/app.js sigue el formato de Prettier (make fmt-ui lo aplica)
bash scripts/verificar-bitacora.sh   # bitácora coherente (solo lee; debe salir con 0)
```

No se compila ni se prueba el instalador desde WSL ni sobre `\\wsl$`: eso se hace en Windows
(ver `docs/COMPILAR-WINDOWS.md`). `SIGNAL_SIMULADO=1` fuerza el modo simulado;
**nunca** `SIGNAL_SIMULADO=0` desde una sesión de Claude.

## Reglas que no se negocian

- **Ningún servicio real de la empresa**: nada de Jira, Confluence ni credenciales reales. Solo
  el modo simulado, mocks (wiremock) y datos ficticios; nunca datos reales de personas ni clientes.
- **Sin tokens ni contraseñas** en logs, archivos, mensajes de error ni la bitácora. El token vive
  en el Administrador de credenciales de Windows.
- **Sin efectos en el sistema durante el desarrollo**: en modo simulado no se registra el inicio
  con el sistema operativo y los avisos llevan el prefijo «[Simulado]». No dejes procesos de la
  app corriendo (usa `timeout`).
- **Los cálculos viven en `src/domain/`**; la interfaz no reimplementa reglas.
- **`ui/app.js` sigue el formato de Prettier** (`.prettierrc.json`; la versión está fijada en el
  `Makefile`). Se aplica con `make fmt-ui` y `make check` lo comprueba. Prettier actúa **solo** sobre
  ese archivo (`.prettierignore`): si tu editor formatea al guardar, que use esa configuración. Un
  reformateo accidental con otra configuración produjo un diff de más de 2000 líneas (entrada 012).
- **Idioma.**
  - **Código en inglés**: identificadores, módulos, archivos, comentarios, nombres serializados
    (campos JSON y TOML), comandos de Tauri, códigos de error y archivos en disco. También van en
    inglés los textos para quien programa: aserciones, `expect`, logs y mensajes de consola. Se
    tradujo en las tareas 5.10 a 5.14; los nombres nuevos siguen `docs/GLOSARIO.md`.
  - **En español queda lo que ve el usuario de la app** (interfaz, mensajes de error, avisos,
    tooltips, valores mostrados como «Todos») y la documentación del repo (`CLAUDE.md`, `docs/`,
    bitácora).
  - Los atajos de `make` y los scripts de `scripts/` conservan sus nombres.
  - `tests/parity/legado.js` es el JS original y no se traduce.
  - Comentarios mínimos: el código se explica con nombres; la historia y el porqué van a la
    bitácora.
- Los criterios aduaneros, tributarios o legales que aparezcan en textos son referenciales y los
  valida el responsable competente.

## Flujo de ramas

```
main ── develop ── tarea/N.M-tema   (en la carpeta principal; en .worktrees/N.M solo en olas en paralelo)
```

- Cada **tarea** nace de `develop` al día y vuelve a `develop` por PR con **merge commit** (nunca
  *squash* ni *rebase and merge*: los hashes cambian y la historia deja de compartirse).
- **Worktrees solo cuando hay varios agentes a la vez** (decisión del autor, 2026-12-10). Una tarea
  de un solo agente se hace en la carpeta principal, en su rama; una ola con tareas en paralelo
  usa un worktree `.worktrees/N.M` por tarea (`make tarea … wt=1`).
- El `develop` local debe ser igual a `origin/develop` antes de crear una tarea: si arrastra fusiones
  traídas de `main`, la rama nace con commits de más y `make commit` se niega (entrada 037).
- Las **fases no son ramas**: solo agrupan tareas en `docs/PLAN-FASE-N.md` y en
  `docs/bitacora/fase-N/`. El `N` de `N.M` es la fase.
- Una tarea termina en **un solo commit** (`Tarea: N.M <tema>`) que lleva su entrada de bitácora.
- Una tarea sin terminar se mantiene al día con `develop` (rebase o merge, con el «sí» del autor).
- `develop` → `main` por PR con merge commit, al publicar una versión.
- Tras fusionar una tarea, `make finish` vuelve a `develop` al día y borra la rama local (y retira su
  worktree, si tiene); la remota la borra el autor.
- **Claude no hace commit, push, PR, merge ni crea ramas sin el «sí» explícito del autor** para esa
  operación. Los agentes ejecutores tienen git bloqueado.

## Atajos de make (los corre el autor)

`make` sin argumentos lista todo. Los atajos del flujo de arriba, para una tarea de un solo agente:

```bash
make tarea n=4.10 tema=algo   # rama tarea/4.10-algo desde develop al día, en la carpeta principal
make check                    # ui-check + ui-format + bitácora + clippy + pruebas
make commit                   # un solo commit «Tarea: 4.10 algo» (enmienda si aún no se subió)
make ship                     # push + PR + fusión con merge commit (pregunta antes; yes=1 no pregunta)
make finish n=4.10            # vuelve a develop al día y borra la rama local ya fusionada
```

En una ola con varios agentes en paralelo, cada tarea va en su worktree:
`make tarea n=4.10 tema=algo wt=1` crea `.worktrees/4.10`, se trabaja con `cd .worktrees/4.10` y
`make finish n=4.10` se corre desde la carpeta principal y retira también el worktree.

Además: `make update` (rebase sobre `origin/develop` y verificación de la bitácora), `make prune`
(retira todo lo ya fusionado), `make status`, `make sync` y `make promote` (PR `develop → main`; nunca
fusiona). Siguen mandando las reglas de arriba: Claude no ejecuta `commit`, `push`, `pr`, `merge`,
`ship`, `finish`, `update`, `prune` ni `promote` sin el «sí» del autor, y `check` y `run` (largos) los
corre el autor.

### Publicar una versión

`main` solo recibe PR desde `develop`: nadie hace commit directo en `main` y el release solo pone el
tag. Lo visible de cada tarea se anota en `[Unreleased]` de `CHANGELOG.md`.

**`make publicar` es la guía**: solo lee, marca los pasos hechos (✓) y da el siguiente comando exacto
(➜). Se corre en cualquier momento, desde cualquier rama.

```bash
make tarea n=6.20 tema=version-0-3-1   # 1. la versión se sube en una tarea (tema sin puntos)
make bump bump=patch                   #    o minor|major, o ver=X.Y.Z; DRY_RUN=1 simula; admite cambios sin commit
make commit · make ship · make finish n=6.20   # un solo commit, a develop
make promote                           # 2. PR develop → main; se fusiona con merge commit (gh pr merge N --merge)
make release                           # 3. tag vX.Y.Z en origin/main; 4. Actions compila y publica
```

- `make bump` cambia la versión en `Cargo.toml`, `Cargo.lock` y `tauri.conf.json`, y pasa la sección
  `[Unreleased]` del CHANGELOG a `[X.Y.Z] - fecha`. Acepta la versión actual si su tag aún no existe.
- `make release` se corre desde cualquier carpeta, sin cambiar de rama. Antes de crear nada
  comprueba tres cosas: que `main` tiene todo lo de `develop`, que la versión coincide en los dos
  archivos y que el tag está libre.
- Al llegar el tag, GitHub Actions (`.github/workflows/release.yml`) compila el instalador NSIS en
  Windows, lo adjunta al release como `Signal-Aduana-windows-x64-setup.exe` y lo publica.
- **Actualizador** (desde la 6.13): la app consulta `latest.json` del último release y se actualiza
  sola. Cada release va firmado con la llave del actualizador: el workflow usa el secreto
  `TAURI_SIGNING_PRIVATE_KEY` y publica `latest.json`. La llave se crea **una sola vez** con
  `make updater-key` dentro de una tarea: guarda la privada en `~/.tauri/signal-aduana.key`, la sube
  como secreto y escribe la pública en `tauri.conf.json`. Hay que respaldarla, porque si se pierde
  las versiones instaladas ya no se actualizan solas. Claude nunca la ejecuta ni ve la llave.
  `make release` se niega mientras falte la llave o el secreto.
- El instalador no lleva firma de código de Windows (SmartScreen avisa): queda para la fase 7.
- El número de tarea de una versión es el siguiente libre del plan: antes de `make tarea`, revisa el
  mapa de tareas para no repetir uno.
- El repo es público, así que el instalador también lo es (decisión del autor, 2026-11-18).
- `make version` muestra la versión actual y el último tag; `make notes`, lo pendiente de publicar.
- Claude no ejecuta `bump`, `promote` ni `release` sin el «sí» del autor; con `DRY_RUN=1` sí, porque no
  modifican nada.

## Bitácora (obligatoria)

Una entrada por tarea en `docs/bitacora/fase-N/NNN-<tema>.md` (NNN global; el tema es el de la rama
sin el `N.M-`), más su fila en el índice `docs/bitacora/README.md`. Viaja en el mismo commit que el
cambio. Formato, reglas y la skill: `docs/bitacora/README.md` y `.claude/skills/bitacora/`.

- Hechos, no intenciones: lo que no se probó va en **Pendientes**.
- Las entradas de tareas ya fusionadas no se reescriben; solo admiten notas con fecha.
- Antes de entregar una rama, y de nuevo tras cada rebase o fusión que toque el índice, corre
  `bash scripts/verificar-bitacora.sh`: comprueba enlaces del índice, fase y secciones de cada
  entrada, numeración, marcas de conflicto de git y URLs o correos. Mira el resultado **fusionado**,
  no solo la rama: así se detectó un índice que llegó a `develop` con marcas de conflicto.
- Con varios agentes, **una rama = una entrada = un dueño**: el orquestador es el único que escribe
  la entrada. Cada ejecutor termina su reporte con un bloque `DEVLOG CONTRIBUTION` y no toca
  `docs/bitacora/`.

## Forma de trabajar: Claude orquesta, otros ejecutan

Se usa la skill `delegar` con la configuración de `.claude/delegar.json`.

- **Claude (modelo más avanzado) solo planifica**: parte el trabajo en tareas pequeñas, escribe
  cada tarea autocontenida (objetivo, archivos que posee, valores exactos, criterios comprobables)
  y revisa el resultado. No programa lo que puede delegar.
- **Ejecutores baratos**: subagentes Sonnet 5.5 (esfuerzo medio) u opencode con modelos
  `opencode/*-free`, según `~/.config/delegar/config.json`. Con modelos gratuitos, solo datos
  ficticios.
- **Antes de lanzar una ola**: Claude presenta tareas, archivos, modelo y nombres de rama y espera
  el «sí» del autor. Dos tareas de la misma ola nunca comparten archivo; lo que depende de otra
  va a una ola posterior.
- Las tablas compartidas (índice de bitácora, `docs/PLAN-FASE-N.md`, `CLAUDE.md`) las escribe solo
  Claude.
- **Revisión y check final solo con aprobación del autor**: al recibir el reporte, Claude lee el
  reporte y el diff y lo presenta; **espera la aprobación del autor** antes de hacer el check de
  cierre y de entregar la rama.
- **Comandos largos** (builds, `cargo test` completo, `make check`, levantar la app): Claude no
  los ejecuta; dice cuáles son y qué hace cada uno, el autor los corre y comparte el resultado.
- Los ejecutores no tocan git, no leen fuera de su carpeta y reportan desviaciones en vez de
  inventar. Respuesta final breve: archivos, verificaciones reales y pendientes.
