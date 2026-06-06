const CACHE_NAME = 'sahukaar-v2';
const ASSETS = [
  '/',
  '/index.html',
  '/assets/css/style.css',
  '/assets/css/sovereign.css',
  '/assets/css/intelligence.css',
  '/assets/css/vibe.css',
  '/assets/js/common.js',
  '/assets/js/main.js',
  '/assets/js/sovereign.js',
  '/assets/js/intelligence.js',
  '/assets/js/vibe.js',
  '/assets/js/market_api.js',
  '/assets/images/logo.png'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return cache.addAll(ASSETS);
    })
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((cacheNames) => {
      return Promise.all(
        cacheNames.map((cacheName) => {
          if (cacheName !== CACHE_NAME) {
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
});

self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((response) => {
      return response || fetch(event.request);
    })
  );
});
