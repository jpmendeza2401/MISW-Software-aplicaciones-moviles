# MISW - Aplicaciones Móviles

Aplicación móvil **Vinilos**, desarrollada como parte del curso **Desarrollo de Software para Aplicaciones Móviles (MISW)** de la Universidad de los Andes.

Esta aplicación permite consultar álbumes y coleccionistas, visualizar información detallada, publicar comentarios, crear álbumes, asociar tracks y agregar álbumes a las colecciones de los usuarios.

## Requisitos

Para instalar, ejecutar y probar la aplicación se necesita:

- Android Studio y Android SDK.
- JDK compatible con la configuración de Gradle del proyecto.
- Node.js LTS y npm.
- Dispositivo Android o emulador.
- ADB instalado y configurado en el PATH.
- Conexión a Internet para consumir el backend desplegado.
- Git Bash o WSL para ejecutar los scripts Bash de reconocimiento en Windows.

## Instalación de la aplicación

### 1. Descargar el APK

1. Ingresa al repositorio del proyecto.
2. Accede a la carpeta `release-EntregaFinal`.
3. Selecciona el archivo `app-local-debug.apk`.
4. Haz clic en **Download** para descargarlo en tu dispositivo o computador.

### 2. Transferir el archivo (si aplica)

Si descargaste el APK desde un computador, transfiérelo al dispositivo Android mediante USB, Google Drive u otro medio disponible.

### 3. Instalar el APK

1. Abre el administrador de archivos del dispositivo.
2. Ubica el archivo `app-local-debug.apk`.
3. Selecciónalo para iniciar la instalación.
4. Si Android muestra una advertencia de seguridad, autoriza la instalación desde esa fuente.
5. Presiona **Instalar** y espera a que finalice el proceso.

### 4. Abrir la aplicación

Una vez instalada, selecciona **Abrir** o busca el icono de Vinilos en el menú de aplicaciones del dispositivo.

## Configuración del backend

La aplicación móvil consume los servicios de una API REST. El proyecto permite configurar un backend local o utilizar el backend desplegado.

### 1. Configurar las URL

En la raíz del proyecto se encuentra el archivo `local.properties.example`. Se debe copiar y crear un archivo llamado `local.properties`.

Este archivo contiene las propiedades necesarias para configurar las direcciones del backend:

```properties
api.url.local=http://10.0.2.2:3000/
api.url.public=https://backvynils-q6yc.onrender.com/
```

El archivo `local.properties` es local y está excluido del control de versiones.

### 2. Utilizar el backend desplegado

Para utilizar el backend desplegado, configura la propiedad:

```properties
api.url.public=https://backvynils-q6yc.onrender.com/
```

La aplicación utiliza esta dirección cuando se genera la variante `remoteDebug`.

Se puede verificar la disponibilidad del servicio mediante:

```bash
curl -s https://backvynils-q6yc.onrender.com/albums
```

### 3. Utilizar un backend local

Para ejecutar la aplicación contra un backend local se debe disponer del proyecto del backend **BackAlbums**, que se ejecuta por defecto en el puerto 3000.

Configura la propiedad:

```properties
api.url.local=http://10.0.2.2:3000/
```

La dirección `10.0.2.2` permite que un emulador Android acceda al servidor que se ejecuta en el computador.

Si se utiliza un dispositivo físico, reemplaza `10.0.2.2` por la dirección IP local del computador en la red Wi-Fi. Por ejemplo:

```properties
api.url.local=http://192.168.1.50:3000/
```

El dispositivo y el computador deben estar conectados a la misma red.

**Nota:** el código fuente del backend no está incluido en este repositorio. Para ejecutarlo localmente se deben seguir las instrucciones del repositorio independiente de BackAlbums.

## Tecnologías utilizadas

- **Kotlin:** lenguaje de programación.
- **Android:** plataforma de desarrollo.
- **Gradle:** herramienta de construcción del proyecto.
- **Retrofit:** comunicación con los servicios REST.
- **Gson:** serialización y deserialización de datos.
- **ViewModel y LiveData:** gestión de la lógica de presentación y estados de la interfaz.
- **Coroutines:** ejecución de operaciones asíncronas.
- **Kraken, Cucumber y Appium:** automatización de pruebas de extremo a extremo.
- **Android Monkey:** pruebas de reconocimiento mediante generación de eventos aleatorios.

## Estructura del proyecto

```text
MISW-Software-aplicaciones-moviles/
├── app/
├── gradle/
├── e2e-kraken/
│   ├── features/
│   ├── scripts/
│   ├── demo-wiki/
│   ├── pendientes/
│   ├── mobile.json
│   └── package.json
├── reconocimiento/
│   └── monkey/
│       └── monkey.sh
├── docs/
│   └── pruebas/
│       └── iteracion-3/
│           ├── accesibilidad/
│           └── reconocimiento/
│               └── monkey/
├── release-EntregaFinal/
│   ├── README.md
│   └── app-local-debug.apk
├── local.properties.example
├── build.gradle.kts
├── settings.gradle.kts
├── gradle.properties
└── README.md
```

## Generación del APK

Para generar el APK desde Android Studio:

1. Abre el proyecto.
2. Espera a que Gradle finalice la sincronización.
3. Selecciona **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
4. Espera a que termine la compilación.
5. Selecciona **Locate** para encontrar el archivo generado.

También es posible generar los APK desde la terminal, ubicada en la raíz del proyecto.

**Backend local:**

```bash
./gradlew assembleLocalDebug
```

**Backend desplegado:**

```bash
./gradlew assembleRemoteDebug
```

En Windows se puede utilizar `.\gradlew` en lugar de `./gradlew`.

Las ubicaciones de salida son:

```text
app/build/outputs/apk/local/debug/
app/build/outputs/apk/remote/debug/
```

## Pruebas automatizadas E2E con Kraken

El proyecto utiliza Kraken, Cucumber y Appium para automatizar la interacción con la aplicación móvil y validar los escenarios correspondientes a las historias de usuario.

### 1. Requisitos

- Node.js LTS y npm.
- Java JDK.
- Android SDK y ADB.
- Appium.
- Driver UiAutomator2.
- Un emulador Android encendido o un dispositivo físico conectado mediante depuración USB.
- Backend disponible.

Instala Appium y el driver UiAutomator2:

```bash
npm install -g appium
appium driver install uiautomator2
```

### 2. Instalar las dependencias de Kraken

Desde la raíz del repositorio, ingresa a la carpeta de pruebas:

```bash
cd e2e-kraken
```

Instala las dependencias:

```bash
npm install
```

Verifica la configuración del entorno:

```bash
npm run doctor
```

El comando comprueba los requisitos necesarios para ejecutar las pruebas.

### 3. Generar el APK para las pruebas

Desde la raíz del proyecto ejecuta:

```bash
./gradlew assembleRemoteDebug
```

El APK generado debe quedar en:

```text
app/build/outputs/apk/remote/debug/app-remote-debug.apk
```

La configuración de Kraken utiliza este archivo mediante `mobile.json`.

Los datos de identificación de la aplicación son:

- Paquete: `com.example.aplicacionvinilos`
- Activity inicial: `com.example.aplicacionvinilos.ui.LoginActivity`

### 4. Verificar el backend y el dispositivo

Comprueba que el backend responda:

```bash
curl -s https://backvynils-q6yc.onrender.com/albums
```

Enciende el emulador o conecta el dispositivo Android. Comprueba que ADB lo reconozca:

```bash
adb devices
```

Debe aparecer un único dispositivo con estado `device`.

### 5. Ejecutar todos los escenarios E2E

Desde la carpeta `e2e-kraken`, ejecuta:

```bash
npm run test
```

Este comando ejecuta los escenarios automatizados definidos en la carpeta `features/`.

También se puede ejecutar directamente mediante:

```bash
npx kraken-node run
```

Los reportes individuales de Kraken se generan en:

```text
e2e-kraken/reports/
```

### 6. Ejecutar escenarios específicos

El proyecto incluye un script para ejecutar únicamente los escenarios cuyo nombre de archivo coincida con el filtro indicado.

Para ejecutar los escenarios de HU07 y HU11:

```bash
npm run solo -- hu07 hu11
```

Para ejecutar un escenario específico:

```bash
npm run solo -- hu07_ca07_1
```

### 7. Generar evidencias de las pruebas

Para ejecutar la suite y generar videos, capturas de pantalla y un reporte HTML consolidado, utiliza:

```bash
npm run evidencias
```

Los resultados se almacenan en:

```text
docs/pruebas/iteracion-3/
```

Cada ejecución genera una carpeta identificada por la fecha y el modelo del dispositivo.

Los principales archivos generados son:

| Archivo o carpeta | Descripción |
|---|---|
| `index.html` | Reporte visual de los escenarios ejecutados. |
| `README.md` | Resumen de los resultados. |
| `resultados.json` | Resultados de la ejecución en formato JSON. |
| `videos/` | Videos de los escenarios ejecutados. |
| `capturas/` | Capturas finales de cada escenario. |

Para generar videos de demostración destinados a la Wiki:

```bash
npm run videos-wiki
```

Los videos se generan en:

```text
docs/videos-wiki/
```

**Consideración:** los videos de evidencia no se versionan directamente en el repositorio debido a su tamaño. Se pueden compartir mediante una carpeta externa y enlazar desde el reporte.

### 8. Consideraciones de las pruebas E2E

- Ejecuta las pruebas con un solo dispositivo conectado para evitar conflictos con ADB.
- Verifica que el APK corresponda a la variante `remoteDebug` configurada en `mobile.json`.
- El backend debe estar disponible antes de iniciar la suite.
- Algunos escenarios realizan operaciones de escritura en el backend, como publicar comentarios o crear registros.
- Si un escenario falla, Kraken puede detener la ejecución de los escenarios posteriores.
- En celulares Honor/Huawei, activa «Permitir depuración ADB en modo Solo carga» para evitar que la depuración USB se desactive al reconectar.

Los escenarios con defectos conocidos se encuentran en `e2e-kraken/pendientes/` y utilizan la extensión `.txt` para evitar que Kraken los ejecute automáticamente.

## Pruebas de reconocimiento con Android Monkey

El proyecto incluye pruebas de reconocimiento utilizando **Android Monkey**, una herramienta que genera eventos aleatorios sobre la aplicación para evaluar su estabilidad ante diferentes interacciones.

Estas pruebas permiten identificar cierres inesperados, bloqueos, excepciones fatales y otros comportamientos no esperados durante la ejecución.

### 1. Requisitos

- Dispositivo Android conectado mediante USB o emulador.
- Depuración USB habilitada.
- ADB instalado y configurado en el PATH.
- Aplicación Vinilos instalada en el dispositivo.
- Bash para ejecutar el script (Git Bash o WSL en Windows).
- scrcpy para grabar la ejecución en video (opcional).
- ffmpeg para convertir el video MKV a MP4 (opcional).

### 2. Preparar la aplicación

Antes de ejecutar la prueba:

1. Instala el APK correspondiente en el dispositivo.
2. Abre la aplicación e inicia sesión como coleccionista.
3. Deja la aplicación en la pantalla de listado de álbumes.
4. Mantén el dispositivo desbloqueado y activa la opción «Permanecer activo».
5. Verifica que exista un único dispositivo conectado:

```bash
adb devices
```

### 3. Ejecutar las pruebas

El script se encuentra en:

```text
reconocimiento/monkey/monkey.sh
```

Desde la raíz del repositorio ejecuta:

```bash
./reconocimiento/monkey/monkey.sh
```

Por defecto, el script utiliza la semilla `4055968573` y genera 2000 eventos aleatorios.

También es posible especificar una semilla y una cantidad de eventos:

```bash
./reconocimiento/monkey/monkey.sh 3735928559
```

Para ejecutar 5000 eventos con una semilla específica:

```bash
./reconocimiento/monkey/monkey.sh 4055968573 5000
```

La semilla permite reproducir una secuencia de eventos utilizando el mismo APK y la misma pantalla inicial.

### 4. Configuración opcional

El script permite modificar el tiempo entre eventos y desactivar la grabación de video:

```bash
THROTTLE=300 VIDEO=0 ./reconocimiento/monkey/monkey.sh 4055968573 2000
```

- `THROTTLE`: tiempo de espera entre eventos, expresado en milisegundos. Por defecto es 300.
- `VIDEO`: permite activar (`1`) o desactivar (`0`) la grabación mediante scrcpy. Por defecto está activada.

### 5. Tipos de eventos generados

La distribución configurada en el script es:

| Tipo de evento | Porcentaje |
|---|---:|
| Toques | 45 % |
| Deslizamientos | 20 % |
| Navegación | 10 % |
| Atrás y menú | 10 % |
| Cambio de Activity | 5 % |
| Rotación de pantalla | 5 % |
| Otras teclas | 5 % |
| Teclas del sistema | 0 % |

### 6. Resultados y evidencias

Los resultados se almacenan automáticamente en:

```text
docs/pruebas/iteracion-3/reconocimiento/monkey/
```

Cada ejecución genera una carpeta identificada por la fecha, el modelo del dispositivo y la semilla utilizada.

Dentro se almacenan:

| Archivo o carpeta | Descripción |
|---|---|
| `resultado.md` | Resumen de la ejecución, configuración y resultados. |
| `monkey.log` | Registro de los eventos generados por Monkey. |
| `logcat.txt` | Registro de actividad del dispositivo. |
| `logcat-crash.txt` | Registro de errores y cierres inesperados. |
| `pantalla_final.png` | Captura de pantalla al finalizar la prueba. |
| `videos/` | Grabación de la ejecución, cuando está habilitada. |

El script analiza los cierres inesperados (CRASH), bloqueos (ANR), excepciones fatales y advertencias de StrictMode.

### 7. Evidencias de reconocimiento de la Iteración 3

Durante la tercera iteración se realizaron dos ejecuciones de reconocimiento con Android Monkey.

| Ejecución | Semilla | Eventos solicitados | Eventos inyectados | Resultado |
|---|---:|---:|---:|---|
| Primera | 4055968573 | 2000 | 2000 | Completada sin incidencias |
| Segunda | 3735928559 | 2000 | 2000 | Completada sin incidencias |

Las ejecuciones se realizaron en un dispositivo NAA-LX3 con Android 15 (API 35), utilizando la aplicación versión 1.0, variante `remoteDebug`.

En ambas ejecuciones se registraron:

- 0 cierres inesperados (CRASH).
- 0 bloqueos (ANR).
- 0 excepciones fatales.
- 0 advertencias de StrictMode.

Los resultados detallados se encuentran en las carpetas correspondientes dentro de `docs/pruebas/iteracion-3/reconocimiento/monkey/`.

### 8. Consideraciones de Android Monkey

- Se recomienda ejecutar las pruebas en un ambiente de pruebas, ya que las interacciones aleatorias pueden generar operaciones sobre el backend compartido.
- La misma semilla, el mismo APK y la misma pantalla inicial permiten reproducir una secuencia de eventos.
- Se debe mantener el dispositivo desbloqueado durante toda la ejecución.
- La grabación de video requiere scrcpy; la conversión a MP4 requiere ffmpeg.
- Si se presenta una incidencia, se recomienda revisar `monkey.log`, `logcat.txt` y `logcat-crash.txt`.

## Consideraciones generales

- El APK de depuración está destinado a pruebas.
- Para distribuir una versión de producción, se recomienda generar un APK firmado.
- La instalación puede variar según la versión de Android y el fabricante del dispositivo.
- La configuración del backend debe corresponder con la variante de compilación seleccionada.
- Las pruebas E2E y de reconocimiento deben ejecutarse preferiblemente contra un ambiente de pruebas.

## Equipo de desarrollo

Proyecto académico desarrollado en equipo en el marco del curso **MISW - Desarrollo de Software para Aplicaciones Móviles**, Universidad de los Andes.
