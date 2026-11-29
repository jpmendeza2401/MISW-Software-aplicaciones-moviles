# Revisión de accesibilidad · Iteración 3

| | |
|---|---|
| Aplicación | Vinilos, APK `remoteDebug` versión 1.0 |
| Dispositivo | Honor NAA-LX3, Android 15 (API 35) |
| Herramientas | Accessibility Scanner (Google), TalkBack, Android Lint, revisión de layouts |
| Fecha | 2026-11-28 |
| Responsable | Diana Cardozo |
| Evidencias en SharePoint | [carpeta de accesibilidad](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/accesibilidad?d=w7cf79978428847deb60603e9ebb857aa&csf=1&web=1&e=ZLsa4c) |

## 1. Qué se revisa

| Criterio | Regla | Herramienta |
|---|---|---|
| Tamaño de las áreas táctiles | Mínimo 48 × 48 dp por elemento tocable | Accessibility Scanner |
| Contraste de color | Texto normal ≥ 4.5:1; texto grande (≥ 18 sp o 14 sp en negrita) ≥ 3:1 (WCAG 2.1 AA) | Accessibility Scanner |
| Etiquetas de contenido | Todo elemento tocable o imagen con significado tiene descripción; las decorativas se ignoran | Scanner, TalkBack, Lint |
| Elementos tocables | Cada elemento tocable se anuncia como botón o enlace y tiene acción | Scanner, TalkBack |
| Texto escalable | El texto usa `sp` y la pantalla sigue siendo legible con fuente grande | Ajustes del sistema + revisión manual |
| Navegación con lector de pantalla | Se puede completar el flujo de cada HU solo con TalkBack | TalkBack |

## 2. Preparación

1. Instalar **Accessibility Scanner** desde Play Store.
2. Activarlo: **Ajustes → Opciones de accesibilidad → Accesibilidad → Accessibility Scanner** (en Honor la ruta
   puede variar; buscar «Accessibility Scanner» en Ajustes). Aparece un botón flotante azul con una marca de verificación.
3. Abrir Vinilos e ingresar como coleccionista (`manollo@caracol.com.co`), salvo donde la tabla indique visitante.
4. En cada pantalla: tocar el botón flotante → **Instantánea** (Snapshot). Si la pantalla tiene scroll, repetir
   la instantánea en cada posición (arriba, medio, abajo).
5. En el resultado: **Compartir** → guardar la imagen en `capturas/` con el nombre de la tabla (por ejemplo
   `P03_detalle_album_arriba.png`). Si no se puede exportar, tomar captura de la pantalla de sugerencias.
6. Anotar cada sugerencia del Scanner en la tabla de la sección 5.

## 3. Recorrido de pantallas

> En esta iteración el recorrido se hizo en **modo Grabar** (botón del Scanner → Grabar, recorrer la app,
> detener), que analiza cada pantalla automáticamente. Los nombres de captura de la tabla aplican al modo
> Instantánea; los resultados reales están en `scanner_2026-11-28/` (sección 5).

| ID | Pantalla | HU | Cómo llegar | Rol | Capturas |
|---|---|---|---|---|---|
| P01 | Inicio de sesión | — | Abrir la app | — | `P01_login.png` |
| P02 | Listado de álbumes | HU01 | Ingresar | Coleccionista (con botón «+») | `P02_albumes.png` |
| P03 | Detalle de álbum | HU02, HU08, HU09 | Tocar el primer álbum | Coleccionista | `P03_detalle_album_arriba.png`, `_tracks.png`, `_comentarios.png`, `_agregar_track.png`, `_comentar.png` |
| P04 | Detalle de álbum | HU02 | Igual que P03 | **Visitante** | `P04_detalle_album_visitante.png` |
| P05 | Listado de coleccionistas | HU05 | Barra inferior → Coleccionistas | Coleccionista | `P05_coleccionistas.png` |
| P06 | Detalle de coleccionista | HU06 | Tocar «Manolo Bellon» | Coleccionista | `P06_coleccionista_arriba.png`, `_albumes.png`, `_artistas.png`, `_notas.png` |
| P07 | Crear álbum | HU07 | Listado de álbumes → botón «+» | Coleccionista | `P07_crear_album_arriba.png`, `_abajo.png` |
| P08 | Crear álbum con «Agregar a mi colección» | HU11 | P07 → activar el interruptor | Coleccionista | `P08_crear_album_coleccion.png` |
| P09 | Selector de fecha | HU07 | P07 → tocar «Fecha de lanzamiento» | Coleccionista | `P09_selector_fecha.png` |
| P10 | Lista desplegable de género | HU07 | P07 → tocar «Género musical» | Coleccionista | `P10_lista_genero.png` |

## 4. Prueba con TalkBack

> **Estado en esta iteración: no completada.** Se activó TalkBack en el dispositivo, pero el recorrido de los
> flujos no se terminó: navegar solo con gestos requiere práctica previa que no se alcanzó en la sesión. Queda
> como deuda técnica de pruebas para la siguiente iteración, junto con la prueba de fuente grande (confirmar A7).
> Los hallazgos A1 y A4 (etiquetas) provienen del Scanner y de la revisión de layouts, y son los que TalkBack
> debería confirmar.

Activar TalkBack y completar, solo con gestos de TalkBack, estos flujos. Anotar si algo no se anuncia, se
anuncia mal o no se puede alcanzar.

1. **HU01 → HU02**: ingresar como visitante, abrir el primer álbum y volver con la flecha.
2. **HU05 → HU06**: ir a Coleccionistas, abrir Manolo Bellon, cambiar de pestaña y volver con la flecha.
3. **HU09**: como coleccionista, escribir y publicar un comentario.
4. **HU07**: abrir Crear álbum y recorrer todos los campos hasta «Guardar álbum».

Prueba adicional de texto escalable: **Ajustes → Pantalla → Tamaño de fuente** al máximo y recorrer P02, P03 y P07.

## 5. Resultados de Accessibility Scanner

Corrida en modo **Grabar** el 2026-11-28 (21:27) sobre el APK `remoteDebug`, recorriendo inicio de sesión,
álbumes, detalle de álbum (con formularios de track y comentario), coleccionistas, detalle de coleccionista
y crear álbum. El Scanner exportó **31 pantallas** con su captura y su reporte en
[`scanner_2026-11-28/`](scanner_2026-11-28/) (`screenN.png` + `reportN.txt`).

| Pantallas del Scanner | Pantalla de la app | HU |
|---|---|---|
| 1, 17, 31 | Inicio de sesión | — |
| 9, 11, 18, 22, 25, 27, 29 | Listado de álbumes | HU01 |
| 2 a 8, 23, 26, 28, 30 | Detalle de álbum (tracks, comentarios, formularios) | HU02, HU08, HU09 |
| 12, 16, 21, 24 | Listado de coleccionistas | HU05 |
| 13, 14, 15, 19, 20 | Detalle de coleccionista | HU06 |
| 10 | Crear álbum | HU07, HU11 |

**160 sugerencias en total**, muchas repetidas porque los mismos elementos (barra superior y barra inferior)
aparecen en casi todas las pantallas:

| Tipo | Sugerencias |
|---|---|
| Ajuste de texto (alto o ancho fijo con texto escalable) | 60 |
| Contraste de la imagen | 35 |
| Contraste del texto | 23 |
| Descripciones de elementos (duplicadas) | 20 |
| Texto no expuesto | 10 |
| Elemento táctil (menor a 48 dp) | 7 |
| Etiqueta del elemento | 5 |

## 6. Hallazgos

Agrupados por elemento. Severidad: **Alta** impide usar una función con tecnología de asistencia ·
**Media** la dificulta · **Baja** es una mejora.

| # | Pantalla | Elemento | Tipo | Detalle | Severidad | Issue |
|---|---|---|---|---|---|---|
| A1 | Detalle de coleccionista (HU06) | Flecha de volver (`toolbar`) | Etiqueta | Sin etiqueta: TalkBack no dice qué hace. Las demás pantallas sí la tienen (`navigationContentDescription="@string/volver"`). Scanner: pantallas 13, 14, 15, 19, 20 | Media | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) |
| A2 | Barra de navegación inferior (todas) | Íconos (`navigation_bar_item_icon_view`) | Contraste de imagen | Ícono del ítem seleccionado `#9F8350` sobre `#4A4458`: 2,58:1 (mínimo 3:1 para íconos). 25 pantallas | Media | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) |
| A3 | Inicio de sesión | Pie «Groove Audiophile Vinyl Archive © Edición Limitada» | Contraste de texto | `#575048` sobre `#121113`: 2,37:1 (mínimo 4,5:1) | Media | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) |
| A4 | Detalle de álbum (HU08) | Campos de track (`trackNameInput`, `trackDurationInput`) y `addTrackButton` | Texto no expuesto | Las etiquetas «Nombre *», «Duración (m:ss) *», el ejemplo «Ej. 5:05» y el mensaje de error no están asociados a su campo: TalkBack lee el campo sin decir qué dato pide | Media | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) |
| A5 | Crear álbum (HU07) y detalle de álbum (HU08) | Texto de ayuda de los campos (`dateInput`, `genreInput`, `trackDurationInput`) | Contraste de texto | Placeholder `#7E7774` sobre `#242126`: 3,62:1 (mínimo 4,5:1) | Baja | [#116](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/116) |
| A6 | Detalle de álbum (HU02) | Duración de cada track (`trackDuration`) | Contraste de texto | `#7E7774` sobre `#121113`: 4,28:1, apenas bajo 4,5:1 | Baja | [#116](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/116) |
| A7 | Barra superior (todas), botones de inicio de sesión, iniciales del coleccionista (`collectorInitials`) | Contenedores con alto fijo | Ajuste de texto | Con la fuente del sistema agrandada el texto puede recortarse. Verificar con «Tamaño de fuente» al máximo | Baja | [#116](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/116) |
| A8 | Listado de álbumes, coleccionistas, inicio de sesión | Títulos «Álbumes», «Coleccionistas», «Groove» | Descripción duplicada | El título de la pantalla repite el texto del ítem de la barra inferior (o el logo repite el nombre): TalkBack anuncia dos veces lo mismo | Baja | — (mejora) |

### Sugerencias descartadas (falsos positivos)

| Sugerencia | Motivo |
|---|---|
| Contrastes cercanos a 1,0:1 (por ejemplo `#1F1E20` sobre `#1A181B` en etiquetas de la barra inferior, `trackName`, `labelInput`, `collectorId`) | El modo Grabar analiza también durante las transiciones: son elementos capturados mientras aparecían o desaparecían |
| Contraste de imagen en portadas (`albumCover`, `coverPreview`) | Son contenido (la portada del álbum), no elementos de interfaz |
| Elemento táctil de 34 dp en el listado de álbumes | Es la última tarjeta, cortada por la barra inferior; completa mide más de 48 dp |
| Contraste de las pestañas del detalle de coleccionista (hallazgo previo de la revisión de layouts) | En esta versión las pestañas tienen fondo oscuro y el Scanner no las marcó |

### Observación adicional

En el listado de álbumes el botón flotante «+» (crear álbum) tapa la flecha de la última tarjeta visible
(pantalla 9). No impide el uso (la tarjeta completa es tocable), pero conviene dejar espacio inferior en la lista.

### Revisión complementaria en un segundo dispositivo

El equipo hizo una segunda revisión con Accessibility Scanner el mismo día, en otro dispositivo
([COMPLETAR: modelo y versión de Android]), recorriendo 29 pantallas. Informe: «Informe de evaluación de
accesibilidad – Aplicación Vinilos» ([carpeta de accesibilidad en SharePoint](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/accesibilidad?d=w7cf79978428847deb60603e9ebb857aa&csf=1&web=1&e=ZLsa4c)); video del recorrido:
<https://www.youtube.com/watch?v=RgzO8l6L2Yw>.

| Categoría | Honor NAA-LX3 (31 pantallas) | Segundo dispositivo (29 pantallas) |
|---|---|---|
| Ajuste de texto | 60 | 85 |
| Contraste del texto | 23 | 42 |
| Elemento táctil | 7 (falso positivo) | 35 |
| Contraste de la imagen | 35 | 28 |
| Texto no expuesto | 10 | 4 |
| Descripciones de elementos y etiquetas | 25 | sin contar en el consolidado |
| **Total** | **160** | **194** |

Las dos corridas coinciden en las categorías principales (ajuste de texto, contraste de texto y de imagen,
texto no expuesto) y en la barra de navegación inferior como foco de contraste de imagen. La diferencia
relevante es el tamaño táctil:

| # | Pantalla | Elemento | Tipo | Detalle | Severidad | Issue |
|---|---|---|---|---|---|---|
| A9 | Varias (según el informe: botones, íconos, navegación y controles de listas) | [COMPLETAR: elementos exactos, a partir de los `reportN.txt` del segundo dispositivo] | Elemento táctil | Áreas táctiles de 40 × 40 dp (mínimo 48 × 48 dp). No aparecieron en el Honor: el resultado depende del dispositivo (densidad de pantalla) o de pantallas no recorridas en la primera corrida | Media | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) |

## 7. Buenas prácticas ya presentes

- Las imágenes con significado tienen descripción: portada del álbum (`coverImage`, `albumCover`), imagen del
  artista (`performerImage`), botón crear álbum (`createAlbumButton`).
- Las imágenes decorativas están marcadas con `importantForAccessibility="no"` y TalkBack no las anuncia.
- La vista previa de la portada en Crear álbum usa `contentDescription="@null"` porque repite la URL escrita.
- Los tamaños de texto se definen en `sp`, que respetan la escala de fuente del sistema.
- Android Lint de la iteración 3 (`docs/optimizacion/lint-despues-iteracion3/`) no reporta advertencias de accesibilidad.

## 8. Resumen

- 31 pantallas analizadas con Accessibility Scanner en el Honor NAA-LX3 y 29 en un segundo dispositivo (revisión
  complementaria del equipo); 160 sugerencias en el Honor que se reducen a **8 hallazgos** (4 de severidad media y
  4 baja) y 4 grupos de falsos positivos, más **1 hallazgo** propio del segundo dispositivo (A9, áreas táctiles de 40 dp).
- Ningún hallazgo de severidad alta: todas las funciones de las HU se pueden alcanzar.
- Lo más importante para corregir: la flecha sin etiqueta del detalle de coleccionista (A1), el contraste de los
  íconos de la barra inferior (A2, presente en todas las pantallas) y la asociación de etiquetas con los campos
  del formulario de tracks (A4).
- Pendiente (deuda técnica): prueba con TalkBack (sección 4) y prueba con fuente grande para confirmar A7.
