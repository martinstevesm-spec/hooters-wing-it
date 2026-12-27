const CACHE_NAME = 'hooters-wing-it-v2';
const ASSETS = [
  './',
  './index.html',
  './manifest.json',
  './assets/icon-192.png',
  './assets/icon-512.png',
  './assets/sprites/sunny_front.png',
  './assets/sprites/sunny_side.png',
  './assets/sprites/sunny_back.png',
  './assets/sprites/chef_front.png',
  './assets/sprites/chef_side.png',
  './assets/sprites/hootie_front.png',
  './assets/sprites/cust_jersey.png',
  './assets/sprites/cust_superfan.png',
  './assets/sprites/cust_biker.png',
  './assets/sprites/cust_champ.png'
];

self.addEventListener('install', (e) => {
  e.waitUntil(caches.open(CACHE_NAME).then((c) => c.addAll(ASSETS)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    ).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (e) => {
  // Network-first for HTML so updates show up immediately on refresh, fallback to cache offline
  if (e.request.mode === 'navigate' || e.request.url.endsWith('.html')) {
    e.respondWith(
      fetch(e.request)
        .then((res) => {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((c) => c.put(e.request, copy));
          return res;
        })
        .catch(() => caches.match(e.request))
    );
    return;
  }
  e.respondWith(
    caches.match(e.request).then((cached) => cached || fetch(e.request))
  );
});
