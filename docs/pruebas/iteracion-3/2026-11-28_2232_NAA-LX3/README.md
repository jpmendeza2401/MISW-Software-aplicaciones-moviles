# Resultados de las pruebas E2E · Vinilos

**Los 23 escenarios pasaron.**

| Dato | Valor |
|---|---|
| Fecha de la corrida | 28 de noviembre de 2026 a las 10:32 p. m. |
| Dispositivo | NAA-LX3 · Dispositivo físico |
| Sistema | Android 15 (API 35) |
| Versión probada | `test/estrategia-v4` @ `c69285e` + cambios sin confirmar · APK remoteDebug |
| Herramienta | Kraken (Cucumber + Appium) |
| Duración de las pruebas | 867.3 s |
| Videos | [Carpeta de videos](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/2026-11-28_2232_NAA-LX3?d=w3254428715e94909bc7e4a9bb51a1600&csf=1&web=1&e=5g4hWA), un video por escenario |

El detalle paso a paso está en `index.html` (descargar y abrir en el navegador).

## Resumen por historia de usuario

| HU | Historia | Escenarios | Pasaron | Fallaron | No ejecutados |
|---|---|---:|---:|---:|---:|
| HU01 | Consultar catálogo de álbumes | 2 | 2 | 0 | 0 |
| HU02 | Consultar la información detallada de un álbum | 4 | 4 | 0 | 0 |
| HU05 | Consultar el listado de coleccionistas | 2 | 2 | 0 | 0 |
| HU06 | Consultar la información detallada de un coleccionista | 2 | 2 | 0 | 0 |
| HU07 | Crear un álbum | 4 | 4 | 0 | 0 |
| HU08 | Asociar tracks a un álbum | 3 | 3 | 0 | 0 |
| HU09 | Publicar un comentario sobre un álbum | 4 | 4 | 0 | 0 |
| HU11 | Agregar un álbum a la colección del coleccionista | 2 | 2 | 0 | 0 |

## Detalle por escenario

| HU | Escenario | Resultado | Duración | Pantalla final | Video |
|---|---|---|---:|---|---|
| HU01 | CA01.1 Ver el listado de álbumes | ✅ pasó | 21.0 s | [captura](capturas/HU01/hu01_ca01_1_ver_listado.png) | `hu01_ca01_1_ver_listado.mp4` |
| HU01 | CA01.2 Ir al detalle de un álbum | ✅ pasó | 22.1 s | [captura](capturas/HU01/hu01_ca01_2_ir_al_detalle.png) | `hu01_ca01_2_ir_al_detalle.mp4` |
| HU02 | CA02.1 Ver la información del álbum | ✅ pasó | 24.1 s | [captura](capturas/HU02/hu02_ca02_1_informacion.png) | `hu02_ca02_1_informacion.mp4` |
| HU02 | CA02.2 Ver los tracks del álbum | ✅ pasó | 23.1 s | [captura](capturas/HU02/hu02_ca02_2_tracks.png) | `hu02_ca02_2_tracks.mp4` |
| HU02 | CA02.3 Ver los comentarios del álbum | ✅ pasó | 28.4 s | [captura](capturas/HU02/hu02_ca02_3_comentarios.png) | `hu02_ca02_3_comentarios.mp4` |
| HU02 | CA02.5 Volver al listado con la flecha | ✅ pasó | 24.1 s | [captura](capturas/HU02/hu02_ca02_5_volver.png) | `hu02_ca02_5_volver.mp4` |
| HU05 | CA05.1 Ver el listado de coleccionistas | ✅ pasó | 23.3 s | [captura](capturas/HU05/hu05_ca05_1_ver_listado.png) | `hu05_ca05_1_ver_listado.mp4` |
| HU05 | CA05.2 Ir al detalle de un coleccionista | ✅ pasó | 23.8 s | [captura](capturas/HU05/hu05_ca05_2_ir_al_detalle.png) | `hu05_ca05_2_ir_al_detalle.mp4` |
| HU06 | CA06.1 Ver la información del coleccionista | ✅ pasó | 25.3 s | [captura](capturas/HU06/hu06_ca06_1_informacion.png) | `hu06_ca06_1_informacion.mp4` |
| HU06 | CA06.2 Cambiar entre álbumes, artistas y notas | ✅ pasó | 27.0 s | [captura](capturas/HU06/hu06_ca06_2_pestanas.png) | `hu06_ca06_2_pestanas.mp4` |
| HU07 | CA07.1 El coleccionista crea un álbum | ✅ pasó | 85.0 s | [captura](capturas/HU07/hu07_ca07_1_crear_album.png) | `hu07_ca07_1_crear_album.mp4` |
| HU07 | CA07.2 No se crea un álbum con el formulario vacío | ✅ pasó | 30.4 s | [captura](capturas/HU07/hu07_ca07_2_nombre_invalido.png) | `hu07_ca07_2_nombre_invalido.mp4` |
| HU07 | CA07.3 No se crea un álbum con una portada que no es URL | ✅ pasó | 36.0 s | [captura](capturas/HU07/hu07_ca07_3_portada_invalida.png) | `hu07_ca07_3_portada_invalida.mp4` |
| HU07 | CA07.4 El visitante no puede crear álbumes | ✅ pasó | 20.1 s | [captura](capturas/HU07/hu07_ca07_4_visitante.png) | `hu07_ca07_4_visitante.mp4` |
| HU08 | CA08.2 No se agrega un track con la duración en otro formato | ✅ pasó | 36.1 s | [captura](capturas/HU08/hu08_ca08_2_formato_duracion.png) | `hu08_ca08_2_formato_duracion.mp4` |
| HU08 | CA08.3 No se agrega un track de menos de un minuto | ✅ pasó | 35.1 s | [captura](capturas/HU08/hu08_ca08_3_duracion_corta.png) | `hu08_ca08_3_duracion_corta.mp4` |
| HU08 | CA08.4 El visitante no puede agregar tracks | ✅ pasó | 51.9 s | [captura](capturas/HU08/hu08_ca08_4_visitante.png) | `hu08_ca08_4_visitante.mp4` |
| HU09 | CA09.1 El coleccionista publica un comentario | ✅ pasó | 44.0 s | [captura](capturas/HU09/hu09_ca09_1_publicar.png) | `hu09_ca09_1_publicar.mp4` |
| HU09 | CA09.2 No se publica un comentario sin descripción | ✅ pasó | 40.4 s | [captura](capturas/HU09/hu09_ca09_2_descripcion_vacia.png) | `hu09_ca09_2_descripcion_vacia.mp4` |
| HU09 | CA09.3 El visitante no puede comentar | ✅ pasó | 54.3 s | [captura](capturas/HU09/hu09_ca09_3_visitante.png) | `hu09_ca09_3_visitante.mp4` |
| HU09 | CA09.4 Cancelar limpia el formulario | ✅ pasó | 43.4 s | [captura](capturas/HU09/hu09_ca09_4_cancelar.png) | `hu09_ca09_4_cancelar.mp4` |
| HU11 | CA11.2 No se agrega a la colección con precio cero | ✅ pasó | 80.6 s | [captura](capturas/HU11/hu11_ca11_2_precio_invalido.png) | `hu11_ca11_2_precio_invalido.mp4` |
| HU11 | CA11.3 Precio y estado solo se piden con la opción activa | ✅ pasó | 67.8 s | [captura](capturas/HU11/hu11_ca11_3_campos_ocultos.png) | `hu11_ca11_3_campos_ocultos.mp4` |

## Escenarios apartados por defectos conocidos

No hacen parte de la corrida: fallan mientras exista el defecto que detectan. Se reactivan como pruebas de regresión cuando el defecto se corrija.

| Escenario | Motivo | Archivo |
|---|---|---|
| CA08.1 El coleccionista agrega un track a un álbum | Defecto conocido (issue #112, misma causa que el de HU11): la app confirma «Track agregado», pero la lista de tracks del detalle no muestra todos los elementos (el álbum 100 tiene 7 tracks en el backend y la app muestra 4). Este escenario falla mientras exista el defecto; cuando se corrija, vuelve a features/. Escribe en el backend: cada corrida agrega un track «Track E2E <número>» al primer álbum. | `e2e-kraken/pendientes/hu08_tracks_no_muestra_todos_bug.feature.txt` |
| CA09.1b El comentario publicado aparece en la lista | DEFECTO CONOCIDO (issue #86: https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/86): la app muestra «Comentario publicado» pero el comentario nuevo no se ve en la lista del detalle del álbum. Detectado por este escenario el 15/11/2026 en Honor NAA-LX3 (Android 15) y confirmado manualmente. Este escenario FALLA mientras el defecto exista; por eso está en pendientes/ (.txt). Al corregirse, moverlo a features/ como .feature: queda como prueba de regresión. | `e2e-kraken/pendientes/hu09_comentario_no_aparece_bug.feature.txt` |
| CA09.5 La caja de comentario sigue visible con el teclado abierto | DEFECTO CONOCIDO (issue #87: https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/87): en dispositivo físico, al abrir el teclado el formulario queda reducido a una franja y la caja de texto deja de verse. Este escenario FALLA mientras el defecto exista; por eso está en pendientes/ (.txt) y no se ejecuta con la suite. Activarlo (mover a features/ como .feature) cuando el defecto se corrija, para que quede como prueba de regresión. Requiere agregar el paso «toco la caja de descripción del comentario» (clic sin cerrar teclado). | `e2e-kraken/pendientes/hu09_teclado_bug.feature.txt` |
| CA11.1 El coleccionista crea un álbum y lo agrega a su colección | Defecto conocido (issue #112): la app confirma «Álbum creado», pero el álbum no aparece en la pestaña Álbumes del coleccionista con el precio registrado. Este escenario falla mientras exista el defecto; cuando se corrija, vuelve a features/ como prueba de regresión. Escribe en el backend: crea un álbum y lo asocia al coleccionista de prueba con un precio único por corrida, que es lo que se busca después en su detalle. | `e2e-kraken/pendientes/hu11_coleccion_no_muestra_album_bug.feature.txt` |

_Generado por `e2e-kraken/scripts/evidencias.js`._
