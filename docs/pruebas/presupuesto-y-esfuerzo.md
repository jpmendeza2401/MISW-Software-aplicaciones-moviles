# Presupuesto y distribución del esfuerzo de pruebas · Vinilos

> Sección para la estrategia de pruebas v4. Las cifras marcadas con **[VALIDAR]** son supuestos del equipo de
> pruebas y deben confirmarse antes de la entrega.

## 1. Supuestos

| Supuesto | Valor | Fuente |
|---|---|---|
| Integrantes | 4: Diana Cardozo, Jhon Alejandro Angel Rodriguez, Alejandro Ortiz, Juan Pablo Méndez | Autores del repositorio |
| Duración | 8 semanas: de la semana 1 (inicia el 5 de octubre) a la semana 8 (cierra el 29 de noviembre de 2026) [VALIDAR fechas] | Calendario del curso |
| Iteraciones | Iteración 1: semanas 3–4 (HU01, HU02) · Iteración 2: semanas 5–6 (HU05, HU06, HU09) · Iteración 3: semanas 7–8 (HU07, HU08, HU11) | Backlog y estrategias v2 y v3 |
| Dedicación total al proyecto | 12 h/semana por integrante = 384 h del equipo | Estimación aproximada del equipo |
| Dedicación a pruebas | Responsable de pruebas: 8 h/semana · cada desarrollador: 3 h/semana (pruebas unitarias, corrección y verificación de defectos, perfilado) | Estimación del equipo |
| Tarifa de referencia | 18 USD/h (QA/automatización mid-level, Colombia) | Jobicy, Glassdoor Bogotá y SalaryExpert Colombia (2025), usadas en la estrategia de pruebas del curso de Pruebas Automatizadas |
| TRM de referencia | COP 4.000 por USD | Misma referencia |

## 2. Presupuesto

### 2.1 Recursos humanos

| Integrante / rol en pruebas | Horas/semana | Semanas | Horas | Tarifa USD/h | Costo USD |
|---|---|---|---|---|---|
| Diana Cardozo: responsable de pruebas (estrategia, E2E Kraken, reconocimiento, accesibilidad, reporte de defectos) | 8 | 8 | 64 | 18 | 1.152 |
| Jhon Alejandro Angel Rodriguez: desarrollo (pruebas unitarias, corrección de defectos) | 3 | 8 | 24 | 18 | 432 |
| Alejandro Ortiz: desarrollo (pruebas unitarias, Lint, perfilado) | 3 | 8 | 24 | 18 | 432 |
| Juan Pablo Méndez: desarrollo e integración (pruebas unitarias, revisión de PR, release) | 3 | 8 | 24 | 18 | 432 |
| **Total** | **17** | | **136** | | **2.448** |

Las 136 h de pruebas equivalen al 35 % de las 384 h del proyecto. Es un costo de referencia del esfuerzo
académico a precio de mercado, no un desembolso real.

### 2.2 Recursos computacionales

| Recurso | Uso | Costo USD |
|---|---|---|
| Computadores personales (4) | Desarrollo, Android Studio, Kraken | 0 |
| Dispositivo físico Honor NAA-LX3, Android 15 | E2E, monkey, accesibilidad, perfilado | 0 (propio) |
| Emuladores de Android Studio | Perfilado y compatibilidad | 0 |
| Android Studio, Kraken (Appium/UiAutomator2), scrcpy, ffmpeg, LeakCanary | Herramientas de prueba | 0 (código abierto o gratuitas) |
| Accessibility Scanner y TalkBack | Revisión de accesibilidad | 0 (Google, gratuitas) |
| GitHub (repositorio, issues, wiki) y OneDrive Uniandes (videos) | Versionamiento y evidencias | 0 (capa gratuita / institucional) |
| Backend desplegado en AWS EC2 `t3.micro` (us-east-1) | Entorno de pruebas compartido (desde la iteración 2; antes en Render, gratuito) | 7,59 (1 mes bajo demanda: 0,0104 USD/h × 730 h). 0 si la cuenta tiene la capa gratuita de 12 meses (750 h/mes de t2.micro o t3.micro) |
| **Total** | | **7,59** (0 con capa gratuita) |

### 2.3 Recursos para contratación de servicios (propuesta)

Se propone un tope de **300 USD** para cubrir las dos brechas que la estrategia no alcanza con recursos propios:
compatibilidad en versiones antiguas de Android con dispositivos reales, y una auditoría de accesibilidad con
lector de pantalla hecha por alguien con experiencia.

| Servicio | Detalle | Unidad | Costo unitario | Cantidad | Costo USD |
|---|---|---|---|---|---|
| Firebase Test Lab: Robo test (exploración sistemática) y compatibilidad en dispositivos físicos | 3 dispositivos físicos (incluido uno con la versión mínima soportada), 30 min cada uno, 2 corridas | hora-dispositivo | 5 | 3 | 15 |
| Firebase Test Lab: mismos tests en dispositivos virtuales | 3 virtuales (API mínima, intermedia y reciente), 30 min, 2 corridas | hora-dispositivo | 1 | 3 | 3 |
| Auditoría de accesibilidad con TalkBack (tester freelance con experiencia en accesibilidad) | Recorrido de los flujos de las 8 HU y reporte de hallazgos | hora | 20 | 8 | 160 |
| Informe de la auditoría con videos | Entregable del freelance | servicio | 40 | 1 | 40 |
| **Total** | | | | | **218** |

Precios de Firebase Test Lab: 5 USD por hora por dispositivo físico y 1 USD por hora por dispositivo virtual;
el plan gratuito Spark incluye 10 corridas diarias en virtuales y 5 en físicos, por lo que la mayor parte de
estas corridas podría no generar costo
(<https://firebase.google.com/docs/test-lab/usage-quotas-pricing>). Precio de EC2 `t3.micro` en us-east-1: 0,0104 USD/h, unos 7,59 USD/mes (<https://calculator.holori.com/aws/ec2/t3.micro>); capa gratuita de AWS para cuentas creadas antes del 15 de julio de 2025 (<https://aws.amazon.com/free/legacy/free-tier-faqs>). Tarifa freelance de referencia: 20 USD/h
para QA LATAM mid-level (Upwork/Workana).

### 2.4 Presupuesto consolidado

| Rubro | Subtotal USD | % |
|---|---|---|
| Recursos humanos | 2.448,00 | 91,6 % |
| Recursos computacionales | 7,59 | 0,3 % |
| Contratación de servicios | 218,00 | 8,2 % |
| **Total estimado** | **2.673,59** | **100 %** |

## 3. Distribución del esfuerzo

### 3.1 Por nivel y técnica

La estrategia toma como referencia la pirámide de pruebas: muchas pruebas pequeñas y rápidas en la base y pocas
pruebas costosas en la cima.

| Nivel | Técnica | Cantidad al cierre | Horas | % |
|---|---|---|---|---|
| Unidad | JUnit + coroutines-test sobre ViewModels, repositorios y validadores | 61 pruebas en 15 clases | 30 | 22 % |
| Sistema (E2E) | Kraken sobre el APK | 24 escenarios en verde + 1 apartado por defecto (8 HU) | 40 | 29 % |
| Sistema (no funcional) | Perfilado de desempeño (`medir.sh`, Android Studio Profiler, LeakCanary) | 8 HU en 3 dispositivos | 20 | 15 % |
| Sistema (reconocimiento) | Monkey con semilla fija | 2 corridas × 2.000 eventos | 6 | 4 % |
| Sistema (exploratoria) | Sesiones manuales con lista guía | 1 sesión por iteración | 10 | 7 % |
| Sistema (accesibilidad) | Accessibility Scanner, Lint, revisión de layouts | 31 pantallas, 8 hallazgos | 10 | 7 % |
| Transversal | Estrategia, evidencias, reporte de defectos (issues) | 4 versiones de la estrategia | 20 | 15 % |
| **Total** | | | **136** | **100 %** |

**Lectura de la pirámide.** La base es la más numerosa (61 pruebas unitarias frente a 24 escenarios E2E), así
que no se cae en el «cono de helado». La capa intermedia (pruebas instrumentadas de integración con Espresso)
está vacía: es la principal deuda técnica. Se propone cubrirla con pruebas Espresso que incluyan verificaciones
automáticas de accesibilidad (Accessibility Test Framework), que además harían repetible la revisión de
accesibilidad.

### 3.2 Cronograma semanal

| Semana | Actividades de pruebas | Técnica (TNT) | Responsables | Recursos computacionales | Horas |
|---|---|---|---|---|---|
| S1 | Entendimiento de la app y del backend, selección de HU, entorno de pruebas | Preparación | Todo el equipo | Computadores, backend local | 17 |
| S2 | Estrategia v1, criterios de aceptación, decisión de herramientas (Kraken) | Planeación | Diana (lidera) | GitHub, OneDrive | 17 |
| S3 | Pruebas unitarias HU01–HU02; montaje de Kraken | Unidad, E2E | Desarrolladores, Diana | Android Studio, emulador | 17 |
| S4 | E2E HU01–HU02, estrategia v2, primeros issues | E2E, exploratoria | Diana | Dispositivo físico, Kraken | 17 |
| S5 | Pruebas unitarias HU05, HU06, HU09; E2E iteración 2 | Unidad, E2E | Todo el equipo | Dispositivo físico, Kraken | 17 |
| S6 | Perfilado en 3 dispositivos, Lint antes/después, estrategia v3, evidencias | Desempeño, E2E | Alejandro (perfilado), Diana | Profiler, LeakCanary, scrcpy | 17 |
| S7 | Pruebas unitarias HU07, HU08, HU11; E2E iteración 3; perfilado iteración 3 | Unidad, E2E, desempeño | Todo el equipo | Dispositivo físico, Kraken | 17 |
| S8 | Monkey, Accessibility Scanner, regresión completa, issues, estrategia v4 | Reconocimiento, accesibilidad, regresión | Diana (lidera), todo el equipo | Dispositivo físico, scrcpy, Scanner | 17 |
| **Total** | | | | | **136** |
