const CACHE_NAME = 'hooters-wing-it-v1';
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
  e.respondWith(
    caches.match(e.request).then((cached) => cached || fetch(e.request))
  );
});
