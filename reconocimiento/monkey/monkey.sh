#!/usr/bin/env bash
# Pruebas de reconocimiento aleatorias (monkey) sobre la app Vinilos.
#
# Uso (desde la raíz del repo, con el celular conectado y la app instalada):
#   ./reconocimiento/monkey/monkey.sh                     # semilla 1, 2000 eventos
#   ./reconocimiento/monkey/monkey.sh 3735928559          # otra semilla
#   ./reconocimiento/monkey/monkey.sh 4055968573 5000     # semilla y número de eventos
#
# Misma semilla + mismo APK + misma pantalla inicial = misma secuencia de eventos,
# así que cualquier hallazgo se puede reproducir.
#
# Variables opcionales:
#   THROTTLE=300   milisegundos entre eventos (por defecto 300)
#   VIDEO=0        no grabar video con scrcpy
#
# Resultados en docs/pruebas/iteracion-3/reconocimiento/monkey/<fecha>_<modelo>_seed<semilla>/

set -uo pipefail

PKG="com.example.aplicacionvinilos"
SEMILLA="${1:-4055968573}"   # 0xf1ae533d
EVENTOS="${2:-2000}"
THROTTLE="${THROTTLE:-300}"
VIDEO="${VIDEO:-1}"

# Distribución de eventos (debe sumar 100). Teclas del sistema en 0: evita que el monkey
# pulse inicio, encendido o volumen y se salga de la prueba.
PCT_TOUCH=45      # toques
PCT_MOTION=20     # deslizamientos (scroll)
PCT_NAV=10        # flechas/teclado de navegación
PCT_MAJORNAV=10   # atrás y menú
PCT_APPSWITCH=5   # abrir otra Activity de la app
PCT_ROTATION=5    # rotar la pantalla
PCT_ANYEVENT=5    # otras teclas (incluye escribir caracteres)
PCT_SYSKEYS=0

RAIZ="$(cd "$(dirname "$0")/../.." && pwd)"

fallar() { echo "ERROR: $*" >&2; exit 1; }

# ---------- Verificaciones ----------
command -v adb >/dev/null || fallar "adb no está en el PATH"
N=$(adb devices | awk 'NR>1 && $2=="device"' | wc -l | tr -d ' ')
[ "$N" -ge 1 ] || fallar "no hay dispositivos conectados (adb devices está vacío)"
[ "$N" -eq 1 ] || [ -n "${ANDROID_SERIAL:-}" ] || fallar "hay $N dispositivos: define ANDROID_SERIAL=<serial>"
adb shell pm path "$PKG" >/dev/null 2>&1 || fallar "la app $PKG no está instalada en el dispositivo"

MODELO=$(adb shell getprop ro.product.model | tr -d '\r' | tr ' ' '_')
ANDROID=$(adb shell getprop ro.build.version.release | tr -d '\r')
SDK=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
VERSION_APP=$(adb shell dumpsys package "$PKG" | grep -m1 versionName | sed 's/.*versionName=//' | tr -d '\r')
FECHA=$(date +%Y-%m-%d_%H%M)
SALIDA="$RAIZ/docs/pruebas/iteracion-3/reconocimiento/monkey/${FECHA}_${MODELO}_seed${SEMILLA}"
mkdir -p "$SALIDA/videos"

echo "Dispositivo: $MODELO · Android $ANDROID (API $SDK) · app $VERSION_APP"
echo "Semilla: $SEMILLA · eventos: $EVENTOS · pausa: ${THROTTLE} ms (≈ $(( EVENTOS * THROTTLE / 60000 )) min)"
echo
echo "Antes de empezar:"
echo "  1. Desbloquea el celular y deja activo «Permanecer activo»."
echo "  2. Abre la app e ingresa como coleccionista (manollo@caracol.com.co)."
echo "  3. Deja la app en la pantalla de Álbumes."
echo "  Ojo: el monkey puede publicar comentarios o tracks con texto aleatorio en el backend compartido."
read -r -p "Presiona Enter para iniciar (Ctrl+C para cancelar)... "

# ---------- Captura ----------
adb logcat -c
adb logcat -v time > "$SALIDA/logcat.txt" 2>&1 &
PID_LOGCAT=$!

PID_VIDEO=""
VIDEO_MKV=""
if [ "$VIDEO" = "1" ] && command -v scrcpy >/dev/null; then
  FLAG_SIN_VENTANA="--no-playback"
  scrcpy --help 2>&1 | grep -q -- '--no-playback' || FLAG_SIN_VENTANA="--no-display"
  # MKV y no MP4: un MP4 escribe su índice al cerrar y, si scrcpy se cierra a la fuerza, queda
  # ilegible. Un MKV se puede reproducir aunque la grabación se corte.
  VIDEO_MKV="$SALIDA/videos/monkey_seed${SEMILLA}.mkv"
  scrcpy $FLAG_SIN_VENTANA --no-audio --record="$VIDEO_MKV" >/dev/null 2>&1 &
  PID_VIDEO=$!
  sleep 2
fi

# Detiene la grabación. Un proceso lanzado en segundo plano desde un script ignora SIGINT,
# así que se usa SIGTERM (scrcpy cierra el video correctamente) y, si en 15 s no termina, SIGKILL.
detener_video() {
  [ -n "$PID_VIDEO" ] || return 0
  kill -TERM "$PID_VIDEO" 2>/dev/null || return 0
  for _ in $(seq 1 15); do
    kill -0 "$PID_VIDEO" 2>/dev/null || { PID_VIDEO=""; return 0; }
    sleep 1
  done
  kill -KILL "$PID_VIDEO" 2>/dev/null
  wait "$PID_VIDEO" 2>/dev/null
  echo "Aviso: scrcpy no cerró a tiempo; el video puede quedar incompleto." >&2
  PID_VIDEO=""
}

terminar() {
  adb shell pkill -f com.android.commands.monkey >/dev/null 2>&1 || true
  detener_video
  kill "$PID_LOGCAT" 2>/dev/null || true
  wait "$PID_LOGCAT" 2>/dev/null || true
}
trap 'trap - INT; echo; echo "Cancelado: guardando lo capturado..."; terminar; exit 130' INT

INICIO=$(date +%s)
adb shell monkey -p "$PKG" -s "$SEMILLA" --throttle "$THROTTLE" \
  --pct-touch "$PCT_TOUCH" --pct-motion "$PCT_MOTION" --pct-nav "$PCT_NAV" \
  --pct-majornav "$PCT_MAJORNAV" --pct-appswitch "$PCT_APPSWITCH" \
  --pct-rotation "$PCT_ROTATION" --pct-anyevent "$PCT_ANYEVENT" --pct-syskeys "$PCT_SYSKEYS" \
  -v -v "$EVENTOS" > "$SALIDA/monkey.log" 2>&1
FIN=$(date +%s)

adb exec-out screencap -p > "$SALIDA/pantalla_final.png" 2>/dev/null || true
terminar
trap - INT
adb logcat -d -b crash > "$SALIDA/logcat-crash.txt" 2>/dev/null || true

# Copia en MP4 para verlo en QuickTime o SharePoint (solo si ffmpeg está instalado).
if [ -n "${VIDEO_MKV:-}" ] && [ -s "$VIDEO_MKV" ] && command -v ffmpeg >/dev/null; then
  ffmpeg -loglevel error -y -i "$VIDEO_MKV" -c copy "${VIDEO_MKV%.mkv}.mp4" && rm -f "$VIDEO_MKV"
fi

# ---------- Análisis ----------
INYECTADOS=$(grep -o 'Events injected: [0-9]*' "$SALIDA/monkey.log" | tail -1 | grep -o '[0-9]*$')
CRASHES=$(grep -c '// CRASH' "$SALIDA/monkey.log")
ANRS=$(grep -c '// NOT RESPONDING' "$SALIDA/monkey.log")
FATALES=$(grep -c 'FATAL EXCEPTION' "$SALIDA/logcat.txt")
STRICT=$(grep -c 'StrictMode policy violation' "$SALIDA/logcat.txt")
DURACION=$(( FIN - INICIO ))

if [ "$CRASHES" -gt 0 ]; then ESTADO="Detenida por cierre inesperado (CRASH)"
elif [ "$ANRS" -gt 0 ]; then ESTADO="Detenida por bloqueo (ANR)"
elif grep -q 'Monkey finished' "$SALIDA/monkey.log"; then ESTADO="Completada sin incidencias"
else ESTADO="Interrumpida (revisar monkey.log)"; fi

cat > "$SALIDA/resultado.md" <<MD
# Monkey · semilla $SEMILLA

| Campo | Valor |
|---|---|
| Fecha | $(date '+%Y-%m-%d %H:%M') |
| Dispositivo | $MODELO · Android $ANDROID (API $SDK) |
| App | \`$PKG\` versión $VERSION_APP (APK remoteDebug) |
| Pantalla inicial | Listado de álbumes, sesión de coleccionista |
| Semilla | $SEMILLA |
| Eventos solicitados / inyectados | $EVENTOS / ${INYECTADOS:-0} |
| Pausa entre eventos | $THROTTLE ms |
| Duración | $(( DURACION / 60 )) min $(( DURACION % 60 )) s |
| **Estado** | **$ESTADO** |

## Distribución de eventos

toques $PCT_TOUCH % · deslizamientos $PCT_MOTION % · navegación $PCT_NAV % · atrás/menú $PCT_MAJORNAV % ·
cambio de Activity $PCT_APPSWITCH % · rotación $PCT_ROTATION % · otras teclas $PCT_ANYEVENT % · teclas del sistema $PCT_SYSKEYS %

## Incidencias

| Tipo | Cantidad | Dónde verlo |
|---|---|---|
| Cierres inesperados (CRASH) | $CRASHES | \`monkey.log\`, \`logcat-crash.txt\` |
| Bloqueos (ANR) | $ANRS | \`monkey.log\` |
| Excepciones fatales en logcat | $FATALES | \`logcat.txt\` (buscar FATAL EXCEPTION) |
| Avisos de StrictMode (build debug) | $STRICT | \`logcat.txt\` (buscar StrictMode) |

## Reproducir

\`\`\`bash
./reconocimiento/monkey/monkey.sh $SEMILLA $EVENTOS
\`\`\`

Video de la corrida: [COMPLETAR: enlace a la carpeta de SharePoint]
MD

echo
echo "==> $ESTADO"
echo "    Eventos inyectados: ${INYECTADOS:-0}/$EVENTOS · CRASH: $CRASHES · ANR: $ANRS · FATAL EXCEPTION: $FATALES"
echo "    Resultados: ${SALIDA#$RAIZ/}"
