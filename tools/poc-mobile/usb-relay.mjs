import { createServer } from 'node:net';
import { resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

const udid = process.env.DEMO_PHONE_UDID;
if (!udid) throw new Error('DEMO_PHONE_UDID est requis.');

const packageRoot = resolve(process.env.APPIUM_HOME,
  'node_modules/appium-xcuitest-driver/node_modules/appium-ios-remotexpc');
const { connectViaUsbmux } = await import(
  pathToFileURL(resolve(packageRoot, 'build/src/index.js')).href
);

const server = createServer({ pauseOnConnect: true }, async (local) => {
  let upstream;
  local.on('error', () => local.destroy());
  local.on('close', () => upstream?.destroy());

  try {
    upstream = await connectViaUsbmux(udid, 8100);
    if (local.destroyed) {
      upstream.destroy();
      return;
    }
    upstream.on('error', () => local.destroy());
    upstream.on('close', () => local.destroy());
    local.pipe(upstream).pipe(local);
  } catch {
    console.error('Connexion USB à WDA impossible sur le port 8100.');
    local.destroy();
  }
});

server.listen(18100, '127.0.0.1');
