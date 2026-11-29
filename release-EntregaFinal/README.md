# MISW - Aplicaciones Móviles | Entrega Final

Aplicación móvil **Vinilos**, desarrollada como parte del curso **Desarrollo de Software para Aplicaciones Móviles (MISW)** de la Universidad de los Andes.

Esta entrega contiene el APK correspondiente a la versión final de la aplicación, que integra las funcionalidades desarrolladas durante las tres iteraciones del proyecto.

## Funcionalidades implementadas

La aplicación permite:

- Consultar el catálogo de álbumes y visualizar su información detallada.
- Consultar el listado de coleccionistas y sus perfiles.
- Visualizar tracks, comentarios y otra información relacionada con los álbumes.
- Publicar comentarios y calificar álbumes.
- Crear nuevos álbumes.
- Asociar tracks a álbumes existentes.
- Agregar álbumes a la colección de un coleccionista.

## Requisitos

Para instalar y ejecutar la aplicación se necesita:

- Un dispositivo Android compatible.
- El archivo APK incluido en esta carpeta.
- Espacio de almacenamiento disponible.
- Permitir temporalmente la instalación de aplicaciones desde fuentes desconocidas, si Android lo solicita.

## Instalación de la aplicación

### 1. Descargar el APK

1. Ingresa al repositorio del proyecto.
2. Accede a la carpeta `release-EntregaFinal`.
3. Selecciona el archivo APK de la entrega final.
4. Haz clic en **Download** para descargarlo.

### 2. Transferir el archivo (si aplica)

Transfiere el APK al dispositivo Android mediante USB, Google Drive u otro medio disponible.

### 3. Instalar el APK

1. Abre el administrador de archivos del dispositivo.
2. Ubica el APK descargado.
3. Selecciónalo para iniciar la instalación.
4. Si Android muestra una advertencia de seguridad, autoriza la instalación desde esa fuente.
5. Presiona **Instalar** y espera a que finalice el proceso.

### 4. Abrir la aplicación

Una vez instalada, selecciona **Abrir** o busca el icono de Vinilos en el menú de aplicaciones del dispositivo.

## Tecnologías utilizadas

- **Kotlin:** lenguaje de programación.
- **Android:** plataforma de desarrollo.
- **Gradle:** herramienta de construcción del proyecto.
- **Retrofit:** comunicación con los servicios REST.
- **Gson:** serialización y deserialización de datos.
- **ViewModel y LiveData:** gestión de la lógica de presentación y estados de la interfaz.
- **Coroutines:** ejecución de operaciones asíncronas.

## Generación del APK

Para generar el APK desde Android Studio:

1. Abre el proyecto.
2. Espera a que Gradle finalice la sincronización.
3. Selecciona **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
4. Espera a que termine la compilación.
5. Selecciona **Locate** para encontrar el archivo generado.

La ubicación del APK depende de la variante de compilación seleccionada. Para la variante RemoteDebug, el archivo se genera normalmente en:

`app/build/outputs/apk/remote/debug/`

## Consideraciones

- El APK incluido corresponde a la entrega final del proyecto académico.
- La instalación puede variar según la versión de Android y el fabricante del dispositivo.
- Esta versión integra las funcionalidades desarrolladas y las correcciones realizadas durante las tres iteraciones.

## Equipo de desarrollo

Proyecto académico desarrollado en equipo en el marco del curso **MISW - Desarrollo de Software para Aplicaciones Móviles**, Universidad de los Andes.
