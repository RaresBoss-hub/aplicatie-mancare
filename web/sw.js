// Service Worker personalizat pentru MasaMea PWA (cache agresiv offline pe iPhone Safari)
const CACHE_NAME = 'masamea-pwa-v2';

const CORE_ASSETS = [
  './',
  './index.html',
  './manifest.json',
  './flutter_bootstrap.js',
  './sqlite3.wasm',
  './drift_worker.js',
  './assets/assets/data/recipes_ro.json',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(CORE_ASSETS)).catch(() => {})
  );
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(
        keys
          .filter((k) => k.startsWith('masamea-pwa-') && k !== CACHE_NAME)
          .map((k) => caches.delete(k))
      )
    )
  );
  self.clients.claim();
});

self.addEventListener('fetch', (event) => {
  const req = event.request;
  if (req.method !== 'GET') return;

  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;

  // Pentru HTML/navigation & flutter_bootstrap.js: network-first cu fallback din cache (actualizări rapide)
  if (req.mode === 'navigate' || url.pathname.endsWith('index.html') || url.pathname.endsWith('flutter_bootstrap.js')) {
    event.respondWith(
      fetch(req)
        .then((res) => {
          if (res && res.status === 200) {
            const copy = res.clone();
            caches.open(CACHE_NAME).then((c) => c.put(req, copy));
          }
          return res;
        })
        .catch(() => caches.match(req).then((r) => r || caches.match('./index.html')))
    );
    return;
  }

  // Pentru resurse grele (canvaskit, wasm, main.dart.js, fonturi, assets): cache-first pentru pornire instantanee!
  event.respondWith(
    caches.match(req).then((cached) => {
      if (cached) return cached;
      return fetch(req).then((res) => {
        if (res && res.status === 200) {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((c) => c.put(req, copy));
        }
        return res;
      });
    })
  );
});
