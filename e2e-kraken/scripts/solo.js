// Corre solo los escenarios cuyo nombre de archivo contiene el texto indicado.
//   npm run solo -- hu11_ca11_1            (un escenario)
//   npm run solo -- hu07 hu11              (todos los de HU07 y HU11)
// Kraken lee todos los .feature de features/, así que los demás se apartan en .solo-aparte/
// mientras corre y se devuelven al terminar, aunque la corrida falle o se cancele con Ctrl+C.
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

const raiz = path.join(__dirname, '..');
const dir = path.join(raiz, 'features');
const aparte = path.join(raiz, '.solo-aparte');

function restaurar() {
  if (!fs.existsSync(aparte)) return;
  for (const f of fs.readdirSync(aparte)) {
    fs.renameSync(path.join(aparte, f), path.join(dir, f));
  }
}

const filtros = process.argv.slice(2);
if (filtros.length === 0) {
  console.error('Uso: npm run solo -- <parte del nombre del .feature> [...]');
  process.exit(1);
}

restaurar(); // por si una corrida anterior se interrumpió a la fuerza
const todos = fs.readdirSync(dir).filter((f) => f.endsWith('.feature'));
const elegidos = todos.filter((f) => filtros.some((x) => f.includes(x)));
if (elegidos.length === 0) {
  console.error(`Ningún .feature coincide con: ${filtros.join(', ')}`);
  process.exit(1);
}

fs.mkdirSync(aparte, { recursive: true });
try {
  for (const f of todos) {
    if (!elegidos.includes(f)) fs.renameSync(path.join(dir, f), path.join(aparte, f));
  }
  console.log(`Escenarios a ejecutar (${elegidos.length}): ${elegidos.join(', ')}`);
  const r = spawnSync('npx', ['kraken-node', 'run'], {
    stdio: 'inherit', cwd: raiz, shell: process.platform === 'win32',
  });
  process.exitCode = r.status ?? 1;
} finally {
  restaurar();
}
