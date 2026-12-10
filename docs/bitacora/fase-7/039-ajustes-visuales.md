# 039 — Ajustes visuales

**Fecha:** 2026-12-10
**Rama:** tarea/7.8-ajustes-visuales → develop
**Fase:** 7
**Ejecutor:** el orquestador (Opus 5.5) planificó y revisó; un subagente Sonnet 5.5 (esfuerzo medio)
implementó en una vuelta. Entrada retroactiva, escrita en la 7.9: el PR #47 se fusionó sin ella.

## 1. Solicitud

El autor pidió cuatro ajustes visuales antes de la fase 7:
1. que los tableros no se apilen en varias filas;
2. quitar o reducir el pie «Fuente», que parecía una leyenda;
3. que la cabecera completa (nombre, botones, semana, tableros y pestañas) quede fija;
4. un modal de Preferencias que no crezca tanto a lo alto, y zoom de toda la app.

Eligió el menú «+N más» para los tableros y el pie de una línea con «¿Cómo se calcula?».

## 2. Motivación

| Problema | Daño real |
|---|---|
| Con muchos tableros, los chips ocupaban dos o tres filas | La barra fija crecía y se comía la pantalla |
| El pie «Fuente» era un párrafo largo de reglas | Ruido visual al final de cada pestaña |
| Solo la semana y las pestañas quedaban fijas | Al desplazar se perdían los botones y el estado de la sincronización |
| Preferencias en una columna, sin zoom en la app | En pantallas pequeñas el modal era muy alto y no había forma de achicar la interfaz |

## 3. Diseño técnico

- **Tableros:** «Todos» y 3 tableros (2 en menos de 760 px). Si el elegido estaba oculto, pasa al
  último lugar visible. El chip «+N más ▾» abre un menú (`role="menu"`) con los demás, que reutiliza
  el clic por `data-b`. Se cierra con Esc, con clic fuera, al perder el foco o al elegir; se navega
  con flechas. Se descartó el carrusel: escondía tableros sin decir cuántos.
- **Pie:** una línea con el estado de los datos, la fecha, las tareas y los registros. El texto
  largo, sin cambios, va en un `<details>` cerrado. Solo su último párrafo pierde el comienzo
  «{estado} del {fecha}.», que pasó a la línea de arriba.
- **Cabecera fija:** `.appbar` sticky con `header.top` y `#stickyBar`, que salió de `#main`. Una
  función `setMain(show)` muestra u oculta los dos juntos, en los siete sitios donde antes se
  cambiaba `#main`. Título a 22 px; el subtítulo se oculta con menos de 700 px de alto.
- **Preferencias:** 760 px de ancho, dos columnas desde 720 px, cabecera y pie (`#prefsError` y
  botones) fijos dentro del diálogo; Diagnóstico a todo el ancho.
- **Zoom nativo** con `getCurrentWebview().setZoom()` y el permiso
  `core:webview:allow-set-webview-zoom`. Pasos de 80 a 150 %, guardado en `localStorage`
  (`spe.zoom`) y aplicado al iniciar. Atajos Ctrl +/−/0 y Ctrl + rueda (con 120 ms de pausa entre
  pasos). Los atajos nativos de WebView2 siguen desactivados, para que el valor guardado mande.

## 4. Archivos

- `ui/index.html`: `.appbar`, `#stickyBar` fuera de `#main`, diálogo con cabecera, cuerpo y pie,
  sección «Pantalla».
- `ui/app.js`: `setMain`, `renderChips` con «+N más», `renderTrace` mínimo, bloque de zoom.
- `ui/styles.css`: cabecera fija y compacta, chips en una fila, menú, pie, diálogo en dos columnas.
- `capabilities/default.json`: permiso de zoom.

## 5. Cómo verificar

Corrido por el ejecutor y revisado por el orquestador: `make fmt-ui`, `make ui-format` («All matched
files use Prettier code style») y `node --check ui/app.js`, sin errores. El orquestador revisó el diff
completo: solo esos 4 archivos y ningún manejador en línea. El autor la vio con `make run` y la
fusionó (PR #47).

## 6. Pendientes

- La línea del CHANGELOG se escribió en la 7.9.
