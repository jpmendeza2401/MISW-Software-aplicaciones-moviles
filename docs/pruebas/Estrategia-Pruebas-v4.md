# Estrategia de pruebas · Aplicación Vinilos

| | |
|---|---|
| Versión | 4.0 (iteraciones 1, 2 y 3 · entrega final) |
| Fecha | 28/11/2026 |
| Responsable de pruebas | Diana Cardozo |
| Equipo | Diana Cardozo, Jhon Alejandro Angel Rodriguez, Alejandro Ortiz, Juan Pablo Méndez |
| Reemplaza a | Versión 3.0 del 15/11/2026 |

## Cambios frente a la versión 3.0

| # | Cambio | Motivo | Sección |
|---|---|---|---|
| 1 | El alcance pasa a las 8 HU del MVP (se agregan HU07, HU08 y HU11) | Iteración 3 | 2 |
| 2 | Pruebas de reconocimiento **aleatorias** con Monkey, semilla fija y resultados | Retroalimentación de la entrega anterior: «No se incluyen pruebas de reconocimiento aleatorias» | 8.1 |
| 3 | Exploración sistemática formalizada (lista guía y registro de sesión) | Reportar resultados de reconocimiento | 8.2 |
| 4 | Revisión de **accesibilidad** con Accessibility Scanner en dos dispositivos, Lint y revisión de layouts | Retroalimentación: «La estrategia no incluye revisión de accesibilidad» | 9 |
| 5 | **Presupuesto y distribución del esfuerzo** | Retroalimentación: «La estrategia no incluye presupuesto ni distribución del esfuerzo» | 10 |
| 6 | 11 escenarios E2E nuevos (HU07, HU08, HU11) y ajustes de robustez de la suite | Cubrir las 8 HU | 6 |
| 7 | Resultados de la iteración 3 y evidencias organizadas por tipo de prueba | Reportar resultados | 11 |
| 8 | Nuevo defecto de causa común (listas incompletas) y hallazgos de accesibilidad | Resultados de la iteración 3 | 12 |

## 1. Objetivo

1. Verificar que la aplicación cumple los criterios de aceptación de las 8 historias de usuario del MVP.
2. Detectar comportamientos inesperados (cierres, bloqueos) mediante pruebas de reconocimiento aleatorias y sistemáticas.
3. Evaluar la accesibilidad de la aplicación y registrar las oportunidades de mejora.
4. Medir el consumo de recursos de cada HU y dejar registro de los resultados.
5. Publicar en el repositorio los resultados de todas las pruebas y reportar cada defecto como issue.

## 2. Alcance

### 2.1 Historias de usuario cubiertas

| HU | Historia | Rol | Iteración |
|---|---|---|---|
| HU01 | Consultar el catálogo de álbumes | Visitante y coleccionista | 1 |
| HU02 | Consultar la información detallada de un álbum | Visitante y coleccionista | 1 |
| HU05 | Consultar el listado de coleccionistas | Visitante y coleccionista | 2 |
| HU06 | Consultar la información detallada de un coleccionista | Visitante y coleccionista | 2 |
| HU09 | Publicar un comentario sobre un álbum | Coleccionista | 2 |
| HU07 | Crear un álbum | Coleccionista | 3 |
| HU08 | Asociar tracks a un álbum | Coleccionista | 3 |
| HU11 | Agregar un álbum a la colección del coleccionista (opción «Agregar a mi colección» al crear el álbum) | Coleccionista | 3 |

### 2.2 Precondición: ingreso a la aplicación

La aplicación abre en una pantalla de inicio de sesión simulado (sin contraseña):

- **Visitante**: botón de invitado. Puede consultar; no puede comentar, crear álbumes ni agregar tracks.
- **Coleccionista**: ingresa con el correo de un coleccionista del backend. Habilita HU07, HU08, HU09 y HU11.

### 2.3 Fuera de alcance

- El backend: se trata como un sistema externo; solo se verifica lo que la app muestra.
- iOS y tabletas.
- Prueba completa con lector de pantalla (TalkBack): queda como deuda técnica (sección 16).

## 3. Niveles, tipos y técnicas de prueba (TNT)

| Nivel | Tipo | Técnica / herramienta | Qué cubre | Objetivo | Estado |
|---|---|---|---|---|---|
| Unidad | Funcional, caja blanca | JUnit + coroutines-test | ViewModels, repositorios y validadores (61 pruebas en 15 clases) | 1 | Implementadas |
| Sistema | Funcional, caja negra | E2E automatizadas con Kraken (Cucumber + Appium/UiAutomator2) | Criterios de aceptación de las 8 HU sobre el APK | 1 | 23 escenarios activos + 4 apartados por defectos |
| Sistema | Reconocimiento aleatorio | Monkey (`adb shell monkey`) con semilla fija | Cierres y bloqueos ante eventos aleatorios | 2 | 2 corridas × 2.000 eventos |
| Sistema | Reconocimiento sistemático | Exploración guiada por lista (manual) | Rotación, red, navegación, teclado, listas, roles | 2 | Lista guía y registro de sesión |
| Sistema | No funcional: accesibilidad | Accessibility Scanner, Android Lint, revisión de layouts | Contraste, tamaño táctil, etiquetas, ajuste de texto | 3 | 2 dispositivos, 8 + 1 hallazgos |
| Sistema | No funcional: desempeño | `medir.sh` (adb), Android Studio Profiler, LeakCanary | Arranque, memoria, fluidez y CPU por HU | 4 | 8 HU en 3 dispositivos + dispositivo físico |
| Sistema | Compatibilidad | Suite E2E en más de un dispositivo | Versión mínima y versión reciente | 1 | Parcial (sección 5.2) |

Las reglas de los formularios (descripción vacía del comentario, nombre mínimo del álbum, formato de duración,
precio entero positivo) se cubren en las pruebas unitarias (`CommentValidatorTest`, `AlbumValidatorTest`,
`TrackValidatorTest`, `CreateAlbumViewModelTest`); los escenarios E2E verifican un caso representativo de cada
regla visto desde la interfaz.

## 4. Por qué Kraken

- Los escenarios se escriben en Gherkin, en español, y se leen como los criterios de aceptación.
- Prueba de caja negra sobre el APK: verifica lo mismo que ve el usuario.
- Un solo proyecto de pruebas para todo el equipo, dentro del repositorio (`e2e-kraken/`).

## 5. Entorno de pruebas

### 5.1 Dispositivos, aplicación y backend

| Elemento | Valor |
|---|---|
| Dispositivo físico | Honor NAA-LX3, Android 15 (API 35), 4 GB de RAM: E2E, monkey, accesibilidad |
| Segundo dispositivo físico | [COMPLETAR modelo]: revisión complementaria de accesibilidad |
| Emuladores | 3 emuladores de Android Studio (sdk_gphone, Android 17): perfilado de la iteración 3 |
| Aplicación | APK de la variante `remoteDebug` |
| Backend | Desplegado por el equipo en AWS EC2 `t3.micro` (`https://44-205-113-54.sslip.io/`) |
| Coleccionista de prueba | `manollo@caracol.com.co` (Manolo Bellon, id 100; dato semilla del backend) |

### 5.2 Versión mínima soportada

El enunciado pide soporte desde Android 5.0 (API 21). La aplicación define `minSdk = 24` (Android 7.0):

- Google Play Services dejó de actualizarse para Android 5.x (API 21 y 22) en julio de 2024.
- Las librerías AndroidX que usa el proyecto tienen como mínimo por defecto API 23.
- [COMPLETAR: decisión final del equipo: mantener 24 con esta justificación, o bajar a 21 y probar en un emulador API 21.]

La suite se ejecutó en Android 15 (físico); el perfilado, en Android 17 (emuladores). No hay ejecución en la versión
mínima: queda como riesgo (sección 15) y se propone cubrirla con Firebase Test Lab (sección 10).

### 5.3 Datos de prueba

- El backend es compartido: los escenarios no dependen de valores fijos y generan nombres únicos por corrida
  («Album E2E <número>», «Track E2E <número>», «Prueba E2E <número>»).
- CA07.1, CA08.1, CA09.1 y CA11.1 **escriben** en el backend. Los datos residuales se limpian por la API
  (`DELETE`) o, si el borrado no es posible (álbumes que estuvieron en una colección), se renombran
  (`PUT /albums/{id}`) y se les asocia un artista para que no queden como basura visible.

## 6. Diseño de los escenarios E2E

### 6.1 Reglas

- Un escenario por archivo `.feature`, con las etiquetas `@user1 @mobile`; Kraken solo lee los `.feature`
  directamente en `e2e-kraken/features/`.
- Nombre del archivo: `hu<NN>_ca<NN>_<n>_<descripción>.feature`.
- Los elementos se ubican por su `android:id` real.
- Si un escenario falla, Kraken detiene la corrida. Para depurar uno solo: `npm run solo -- <parte del nombre>`.

### 6.2 Matriz de trazabilidad

| HU | Código | Escenario | Rol | Qué verifica | Estado |
|---|---|---|---|---|---|
| HU01 | CA01.1 | Ver el listado de álbumes | Visitante | Cada tarjeta completa muestra nombre y artista | Activo |
| HU01 | CA01.2 | Ir al detalle de un álbum | Visitante | El detalle corresponde al álbum tocado | Activo |
| HU02 | CA02.1 | Ver la información del álbum | Visitante | Año, género, sello y descripción | Activo |
| HU02 | CA02.2 | Ver los tracks | Visitante | Nombre y duración, o mensaje de vacío | Activo |
| HU02 | CA02.3 | Ver los comentarios | Visitante | Calificación y texto, o mensaje de vacío | Activo |
| HU02 | CA02.5 | Volver al listado | Visitante | La flecha regresa al listado | Activo |
| HU05 | CA05.1 | Ver el listado de coleccionistas | Visitante | Nombre y resumen de la colección | Activo |
| HU05 | CA05.2 | Ir al detalle de un coleccionista | Visitante | El detalle corresponde al coleccionista tocado | Activo |
| HU06 | CA06.1 | Ver la información del coleccionista | Visitante | Nombre, identificador y pestañas | Activo |
| HU06 | CA06.2 | Cambiar entre pestañas | Visitante | Cada pestaña queda seleccionada | Activo |
| HU07 | CA07.1 | Crear un álbum | Coleccionista | El álbum aparece en el listado | Activo |
| HU07 | CA07.2 | Formulario vacío | Coleccionista | Error «El nombre debe tener al menos 3 caracteres.» | Activo |
| HU07 | CA07.3 | Portada que no es URL | Coleccionista | Error «Ingresa una URL válida (http o https).» | Activo |
| HU07 | CA07.4 | El visitante no puede crear | Visitante | No existe el botón de crear álbum | Activo |
| HU08 | CA08.1 | Agregar un track | Coleccionista | El track aparece en la lista | **Apartado (defecto D1)** |
| HU08 | CA08.2 | Duración en otro formato | Coleccionista | Error de formato m:ss | Activo |
| HU08 | CA08.3 | Duración menor a 1 minuto | Coleccionista | Error de duración mínima | Activo |
| HU08 | CA08.4 | El visitante no puede agregar tracks | Visitante | No existe el formulario | Activo |
| HU09 | CA09.1 | Publicar un comentario | Coleccionista | El formulario se limpia sin error | Activo |
| HU09 | CA09.1b | El comentario aparece en la lista | Coleccionista | El comentario nuevo se ve | **Apartado (#86)** |
| HU09 | CA09.2 | Comentario sin descripción | Coleccionista | Mensaje de error | Activo |
| HU09 | CA09.3 | El visitante no puede comentar | Visitante | No existe el formulario | Activo |
| HU09 | CA09.4 | Cancelar | Coleccionista | El formulario vuelve a su estado inicial | Activo |
| HU09 | CA09.5 | Caja visible con el teclado abierto | Coleccionista | La caja de texto sigue visible | **Apartado (#87, corregido; pendiente reactivar)** |
| HU11 | CA11.1 | Crear y agregar a la colección | Coleccionista | El álbum aparece en la colección con su precio | **Apartado (defecto D1)** |
| HU11 | CA11.2 | Precio cero | Coleccionista | Error «Ingresa un precio entero mayor que 0.» | Activo |
| HU11 | CA11.3 | Precio y estado solo con la opción activa | Coleccionista | Los campos aparecen y desaparecen con el interruptor | Activo |

**Total:** 27 escenarios diseñados · 23 activos · 4 apartados por defectos conocidos (se reactivan como pruebas
de regresión cuando el defecto se corrija).

### 6.3 Limitaciones conocidas del diseño

- **Aserciones condicionales**: CA02.2 y CA02.3 aceptan datos o el mensaje de lista vacía, porque el contenido del
  backend no es fijo.
- **Solo lo visible**: UiAutomator ve únicamente lo que está en pantalla; CA01.1 cuenta solo las tarjetas
  completas por encima de la barra inferior.
- **No automatizado**: listado vacío y error de carga (requieren manipular el backend o la red). Se cubren en la
  exploración sistemática (sección 8.2).

## 7. Análisis de desempeño

| Medición | Dispositivos | HU | Informe |
|---|---|---|---|
| Iteración 2 (antes y después de micro-optimizaciones) | Honor NAA-LX3 (físico) + 2 emuladores | HU01, HU02, HU05, HU06, HU09 | [`docs/optimizacion/perfilado.md`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/optimizacion/perfilado.md) |
| Iteración 3 | 3 emuladores (Android 17) | Las 8 HU | [`docs/optimizacion/perfilado-iteracion-3.md`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/optimizacion/perfilado-iteracion-3.md) |

Métricas por corrida (arranque en frío, Java/Native Heap, PSS total, cuadros lentos, percentiles por cuadro, CPU)
con [`docs/optimizacion/medir.sh`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/optimizacion/medir.sh). Resumen de la iteración 3:

- Arranque en frío: medianas por dispositivo entre 1,15 s y 1,35 s; solo 2 de 24 corridas superan 2 s (HU02).
- Memoria: PSS total entre 78,7 y 92,1 MB en dos emuladores; el tercero muestra picos (hasta 143,9 MB en HU09) que no
  se repiten en los otros y deben volver a medirse antes de atribuirlos a la app.
- Fluidez: los porcentajes de cuadros lentos en emuladores no son representativos de un teléfono real.
- Fugas de memoria: durante las 2 corridas de monkey (4.000 eventos) LeakCanary no reportó objetos retenidos.

## 8. Pruebas de reconocimiento

Evidencias: [`docs/pruebas/iteracion-3/reconocimiento/`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/tree/dev/docs/pruebas/iteracion-3/reconocimiento) ·
videos en [SharePoint](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/reconocimiento?d=wd0b6b5e7f97549adb6f9f9b293537059&csf=1&web=1&e=OfYqnT).

### 8.1 Aleatorias: Monkey

| Aspecto | Valor |
|---|---|
| Herramienta | UI/Application Exerciser Monkey de Android (`adb shell monkey`), orquestado por [`reconocimiento/monkey/monkey.sh`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/reconocimiento/monkey/monkey.sh) |
| Alcance | Solo el paquete de la app (`-p com.example.aplicacionvinilos`), sesión de coleccionista, inicio en el listado de álbumes |
| Reproducibilidad | Semilla fija (`-s`): misma semilla, mismo APK y misma pantalla inicial producen la misma secuencia |
| Eventos | 2.000 por corrida, 300 ms entre eventos |
| Distribución | Toques 45 % · deslizamientos 20 % · navegación 10 % · atrás/menú 10 % · cambio de Activity 5 % · rotación 5 % · otras teclas 5 % · teclas del sistema 0 % |
| Captura | logcat completo, cierres (`logcat -b crash`), video (scrcpy) y pantalla final |

| Corrida | Semilla | Eventos | CRASH | ANR | FATAL EXCEPTION | StrictMode | Duración | Estado |
|---|---|---|---|---|---|---|---|---|
| 2026-11-28 20:33 | 4055968573 (0xf1ae533d) | 2.000 / 2.000 | 0 | 0 | 0 | 0 | 4 min 3 s | Completada sin incidencias |
| 2026-11-28 20:48 | 3735928559 (0xdeadbeef) | 2.000 / 2.000 | 0 | 0 | 0 | 0 | 3 min 54 s | Completada sin incidencias |

**Ventajas observadas**: configuración mínima, reproducibilidad por semilla, detección automática de cierres y
bloqueos, el monkey rechazó los 27 intentos de abrir otras apps.

**Desventajas observadas**: sin modelo de cobertura; eventos desperdiciados: el 5 % de cambios de Activity abrió 55
veces la pantalla de LeakCanary («Leaks», que comparte paquete con la app en builds debug) y 77 veces el inicio de
sesión, mientras que Crear álbum se visitó una sola vez. Para la siguiente iteración se propone `--pct-appswitch 0`.

### 8.2 Sistemáticas: exploración guiada

Sesión manual de 30 minutos por iteración, sobre una historia implementada por otra persona, con esta lista:

1. Rotar el dispositivo en cada pantalla.
2. Activar modo avión antes de cargar un listado y al publicar un comentario o crear un álbum.
3. Navegar hacia atrás con la flecha, con el gesto del sistema y con la barra inferior.
4. Desplazarse rápido en los listados y en las listas del detalle (tracks, comentarios, colección).
5. Abrir el teclado en cada campo de texto y verificar que el contenido sigue visible.
6. Recorrer cada formulario (comentario, crear álbum, track) con datos límite.
7. Repetir los flujos como visitante y como coleccionista.

| Fecha | Duración | Dispositivo | Responsable | Hallazgos |
|---|---|---|---|---|
| Iteración 2 (15/11/2026) | 30 min | Honor NAA-LX3 | Diana Cardozo | Teclado oculta el formulario de comentario (#87) |
| Iteración 3 | [COMPLETAR] | Honor NAA-LX3 | Diana Cardozo | [COMPLETAR] |

Propuesta para automatizar esta exploración: Robo test de Firebase Test Lab (sección 10.3).

## 9. Revisión de accesibilidad

Detalle completo: [`docs/pruebas/iteracion-3/accesibilidad/README.md`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/pruebas/iteracion-3/accesibilidad/README.md) ·
evidencias en [SharePoint](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/accesibilidad?d=w7cf79978428847deb60603e9ebb857aa&csf=1&web=1&e=ZLsa4c).

| Criterio | Regla | Herramienta |
|---|---|---|
| Tamaño táctil | ≥ 48 × 48 dp | Accessibility Scanner |
| Contraste | Texto ≥ 4,5:1 (≥ 3:1 texto grande); íconos ≥ 3:1 (WCAG 2.1 AA) | Accessibility Scanner |
| Etiquetas | Elementos tocables e imágenes con significado tienen descripción | Scanner, Lint, revisión de layouts |
| Ajuste de texto | El texto crece con la fuente del sistema sin recortarse | Scanner, fuente grande |
| Lector de pantalla | Los flujos se completan con TalkBack | TalkBack (deuda técnica) |

**Resultados:** Honor NAA-LX3: 31 pantallas, 160 sugerencias reducidas a 8 hallazgos y 4 grupos de falsos
positivos. Segundo dispositivo (revisión complementaria del equipo): 29 pantallas, 194 observaciones, que aportan 1
hallazgo adicional. Ningún hallazgo impide usar una función (severidad alta).

| # | Hallazgo | Severidad |
|---|---|---|
| A1 | Flecha de volver del detalle de coleccionista sin etiqueta | Media |
| A2 | Ícono seleccionado de la barra inferior con contraste 2,58:1 | Media |
| A3 | Pie del inicio de sesión con contraste 2,37:1 | Media |
| A4 | Etiquetas del formulario de tracks no asociadas a sus campos | Media |
| A5 | Texto de ayuda de los campos con contraste 3,62:1 | Baja |
| A6 | Duración de los tracks con contraste 4,28:1 | Baja |
| A7 | Contenedores de alto fijo que pueden recortar texto con fuente grande | Baja |
| A8 | Títulos que repiten el texto de la barra inferior | Baja |
| A9 | Áreas táctiles de 40 × 40 dp (segundo dispositivo) | Media |

**Buenas prácticas presentes**: descripciones en imágenes con significado, imágenes decorativas excluidas del
lector, tamaños de texto en `sp`, Lint sin advertencias de accesibilidad.

## 10. Presupuesto y distribución del esfuerzo

Detalle, supuestos y fuentes: [`docs/pruebas/presupuesto-y-esfuerzo.md`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/pruebas/presupuesto-y-esfuerzo.md).

### 10.1 Presupuesto consolidado

| Rubro | Detalle | USD | % |
|---|---|---|---|
| Recursos humanos | 136 h de pruebas (8 h/semana de la responsable de pruebas + 3 h/semana de cada desarrollador, 8 semanas) a 18 USD/h | 2.448,00 | 91,6 % |
| Recursos computacionales | Herramientas gratuitas o de código abierto; backend EC2 `t3.micro` (0 con capa gratuita) | 7,59 | 0,3 % |
| Contratación de servicios | Firebase Test Lab (Robo test y compatibilidad en versiones antiguas) + auditoría de TalkBack (freelance) | 218,00 | 8,2 % |
| **Total** | | **2.673,59** | **100 %** |

### 10.2 Distribución del esfuerzo por técnica

| Nivel | Técnica | Horas | % |
|---|---|---|---|
| Unidad | JUnit | 30 | 22 % |
| Sistema | E2E Kraken | 40 | 29 % |
| Sistema | Desempeño | 20 | 15 % |
| Sistema | Reconocimiento (monkey) | 6 | 4 % |
| Sistema | Exploración sistemática | 10 | 7 % |
| Sistema | Accesibilidad | 10 | 7 % |
| Transversal | Estrategia, evidencias, issues | 20 | 15 % |
| **Total** | | **136** | **100 %** |

La base unitaria es la más numerosa (61 pruebas frente a 23 escenarios E2E activos), por lo que no se cae en el
«cono de helado». La capa intermedia (pruebas instrumentadas con Espresso) está vacía; es la principal deuda
técnica. El cronograma semanal (S1 a S8) está en el documento de detalle.

### 10.3 Uso propuesto del presupuesto de servicios

- **Firebase Test Lab**: Robo test (exploración sistemática automática) y la suite en dispositivos físicos y
  virtuales con la versión mínima soportada, para cubrir el riesgo de compatibilidad (sección 5.2).
- **Auditoría con TalkBack** por un tester con experiencia en accesibilidad, para cerrar la deuda de la sección 9.

## 11. Resultados de la iteración 3

### 11.1 Evidencias

| Tipo de prueba | Resultado | En el repositorio | Videos y archivos pesados |
|---|---|---|---|
| E2E (Kraken) | **23 de 23 escenarios pasaron** (8 HU), 28/11/2026 22:32, Honor NAA-LX3 | [`iteracion-3/2026-11-28_2232_NAA-LX3/`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/tree/dev/docs/pruebas/iteracion-3/2026-11-28_2232_NAA-LX3) (README, `index.html`, capturas) | [SharePoint: un video por escenario](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/2026-11-28_2232_NAA-LX3?d=w3254428715e94909bc7e4a9bb51a1600&csf=1&web=1&e=5g4hWA) |
| Reconocimiento aleatorio (Monkey) | 2 corridas, 4.000 eventos, 0 cierres, 0 bloqueos | [`iteracion-3/reconocimiento/monkey/`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/tree/dev/docs/pruebas/iteracion-3/reconocimiento/monkey) (`resultado.md`, logs, pantalla final) | [SharePoint: videos de las corridas](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/reconocimiento?d=wd0b6b5e7f97549adb6f9f9b293537059&csf=1&web=1&e=OfYqnT) |
| Accesibilidad (Accessibility Scanner) | 31 + 29 pantallas, 9 hallazgos | [`iteracion-3/accesibilidad/`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/tree/dev/docs/pruebas/iteracion-3/accesibilidad) (reporte, `scanner_2026-11-28/` con 31 capturas y reportes) | [SharePoint: evidencias de accesibilidad](https://uniandes-my.sharepoint.com/:f:/r/personal/dp_cardozo_uniandes_edu_co/Documents/Attachments/Mobiles_evidencias_pruebas/evudencias_project/iteracion-3/accesibilidad?d=w7cf79978428847deb60603e9ebb857aa&csf=1&web=1&e=ZLsa4c) |
| Desempeño | 8 HU en 3 emuladores | [`docs/optimizacion/perfilado-iteracion-3.md`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/docs/optimizacion/perfilado-iteracion-3.md) | — |
| Unitarias | 61 pruebas en 15 clases | `./gradlew testRemoteDebugUnitTest` | — |
| Iteración 2 (referencia) | 14 de 14 escenarios E2E | [`iteracion-2/`](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/tree/dev/docs/pruebas/iteracion-2) | Enlace en el README de la corrida |

### 11.2 Resumen

- Las 8 HU tienen escenarios E2E automatizados y la suite activa pasa completa en el dispositivo físico.
- La suite detectó un defecto de alta severidad con dos escenarios distintos (CA08.1 y CA11.1); ver D1.
- El monkey no encontró cierres ni bloqueos en 4.000 eventos.
- La revisión de accesibilidad no encontró barreras de severidad alta; quedan 5 hallazgos de severidad media.

## 12. Defectos reportados

| # | Defecto | HU | Severidad | Cómo se detectó | Issue | Estado |
|---|---|---|---|---|---|---|
| D1 | Las listas del detalle no muestran todos sus elementos: tracks (7 en el backend, 4 en la app) y colección del coleccionista (10 en el backend, 2 en la app). Causa probable: `RecyclerView` con `wrap_content` y `nestedScrollingEnabled="false"` dentro de un `ScrollView` | HU02, HU08, HU06, HU11 | Alta | Escenarios CA08.1 y CA11.1, confirmado contra la API | [#112](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/112) | Abierto |
| D2 | El comentario publicado no aparece en la lista. El backend sí lo guarda, y la lista de comentarios tiene la misma estructura que D1: probablemente la misma causa | HU09 | Alta | Escenario CA09.1b | [#86](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/86) | Abierto |
| D3 | Al abrir el teclado, el formulario de comentario queda oculto | HU09 | Alta | Exploratoria | [#87](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/87) | Corregido en PR #107; pendiente reactivar CA09.5 |
| D4 | La portada acepta cualquier URL http(s), aunque no sea una imagen | HU07 | Baja | Revisión de datos del backend | [#113](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/113) | Abierto |
| D5 | En la colección, «Identificador» muestra el id de la asociación, no el del álbum, y la tarjeta no muestra el nombre del álbum | HU06, HU11 | Baja | Revisión de la API | [#114](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/114) | Abierto |
| A1–A9 | Hallazgos de accesibilidad (sección 9) | Varias | Media/Baja | Accessibility Scanner | [#115](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/115) (media) · [#116](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/issues/116) (baja) | Abierto |

## 13. Criterios de entrada y de salida

**Entrada:** la HU está integrada en `dev`, el APK `remoteDebug` compila, el backend responde y los elementos
tienen `android:id`.

**Salida:**

- [x] Cada una de las 8 HU tiene escenarios E2E automatizados.
- [x] La suite activa pasa completa en el dispositivo físico (23/23).
- [x] Pruebas de reconocimiento aleatorias ejecutadas sin cierres ni bloqueos.
- [x] Revisión de accesibilidad con resultados publicados.
- [x] Resultados y evidencias publicados; defectos reportados como issues.
- [ ] La suite pasa en la versión mínima soportada.
- [ ] No quedan defectos de severidad alta abiertos (D1 y D2).

## 14. Proceso en cada iteración

1. **Inicio**: confirmar historias y criterios de aceptación; acordar los identificadores.
2. **Desarrollo**: quien implementa agrega los `android:id` y las pruebas unitarias; pruebas escribe los escenarios.
3. **Antes de integrar a `dev`**: ejecutar la suite completa.
4. **Cierre**: corrida con evidencias, monkey, revisión de accesibilidad, exploración guiada, issues y
   actualización de esta estrategia.

## 15. Riesgos y mitigación

| Riesgo | Mitigación |
|---|---|
| Datos del backend compartido cambian o se acumulan | Nombres únicos por corrida; aserciones condicionales; limpieza por la API (`DELETE`, o `PUT` si no se puede borrar) |
| Un cambio de interfaz rompe escenarios de otras historias | Suite completa antes de cada integración |
| Listas largas: UiAutomator solo ve lo que está en pantalla | Pasos que se desplazan hasta el elemento y que solo cuentan tarjetas completas |
| Ventanas emergentes (listas desplegables, calendario) invisibles para UiAutomator | `enableMultiWindows` y respaldo escribiendo el valor |
| No hay ejecución en la versión mínima soportada | Firebase Test Lab (sección 10.3) |
| Defectos que solo aparecen en dispositivo físico | Ejecución principal en físico; exploración con teclado |

## 16. Lecciones aprendidas y deuda técnica

**Lecciones de la iteración 3:**

- Una prueba que pasa puede empezar a fallar porque los datos crecen: CA01.1 falló cuando la lista de álbumes se
  alargó y la última tarjeta quedó cortada por la barra inferior.
- Un toque puede no llegar a su destino si una lista desplegable sigue abierta encima: los pasos verifican que la
  app reaccionó.
- Dos escenarios de HU distintas fallaron por la misma causa: comparar la app con la API llevó a un defecto de raíz
  (D1) en lugar de dos defectos sueltos.
- No todo lo que crean las pruebas se puede borrar por la API: los datos de prueba deben planearse desde el diseño.

**Deuda técnica:**

| Deuda | Propuesta |
|---|---|
| Prueba completa con TalkBack y con fuente grande | Auditoría contratada (sección 10.3) o sesión con práctica previa |
| Capa intermedia de la pirámide (Espresso) vacía | Pruebas instrumentadas con verificaciones automáticas de accesibilidad (Accessibility Test Framework) |
| Ejecución en la versión mínima soportada | Firebase Test Lab |
| Limpieza automática de datos de prueba | Hook `After` en Kraken que borra lo que creó cada escenario |
| Monkey con 5 % de cambios de Activity hacia LeakCanary | `--pct-appswitch 0` en la siguiente iteración |

## 17. Ejecución

Instrucciones completas en el [README de Kraken](https://github.com/jpmendeza2401/MISW-Software-aplicaciones-moviles/blob/dev/e2e-kraken/README.md).

```bash
./gradlew testRemoteDebugUnitTest                 # pruebas unitarias
./gradlew assembleRemoteDebug                     # APK
cd e2e-kraken && npm run evidencias               # E2E con videos y reporte (docs/pruebas/iteracion-3/)
npm run solo -- hu07                              # E2E de una HU o un escenario
cd .. && ./reconocimiento/monkey/monkey.sh 4055968573   # monkey con semilla
```

## 18. Respuesta a los criterios de evaluación (Calidad)

| Criterio | Dónde se responde |
|---|---|
| La estrategia de pruebas es clara | Todo el documento; cambios frente a v3 al inicio |
| Tiene los componentes esperados | Objetivo (1), alcance (2), TNT (3), entorno (5), diseño (6), presupuesto y esfuerzo (10), criterios (13), proceso (14), riesgos (15) |
| Incluye pruebas E2E para todas las HU | 6.2 (27 escenarios, 8 HU) |
| Incluye el análisis de desempeño de todas las HU | 7 |
| Incluye pruebas de reconocimiento aleatorias y sistemáticas | 8.1 y 8.2 |
| Incluye revisión de accesibilidad | 9 |
| Escenarios de las iteraciones 1 a 3 implementados con Kraken y ejecutados con éxito | 6.2 y 11.1 (23/23) |
| Sin errores desde la versión mínima | 5.2 (riesgo documentado) |
| Resultados de accesibilidad con Accessibility Scanner en el repositorio | 9 y 11.1 |
| Resultados E2E, de reconocimiento y de perfilamiento en el repositorio; errores como issues | 11 y 12 |
