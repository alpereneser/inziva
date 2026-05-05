// ============================================================
// İnziva.net — Service Worker (Minimal)
// ============================================================
// Sadece offline fallback. Hiçbir şeyi cache'lemez.
// Görseller ve asset'ler tarayıcı cache'ine bırakılır.
// ============================================================

const CACHE_NAME = 'inziva-v4';

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(['/offline.html']))
  );
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  // Tüm eski cache'leri sil
  event.waitUntil(
    caches.keys().then((keys) => {
      return Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)));
    })
  );
  self.clients.claim();
});

self.addEventListener('fetch', (event) => {
  // Sadece navigation (sayfa) isteklerinde offline fallback
  if (event.request.mode === 'navigate') {
    event.respondWith(
      fetch(event.request).catch(() => caches.match('/offline.html'))
    );
    return;
  }
  // Diğer her şey: network'e bırak, hiç cache'leme
});

// Push Notification
self.addEventListener('push', (event) => {
  const data = event.data ? event.data.json() : {};
  event.waitUntil(
    self.registration.showNotification(data.title || 'İnziva', {
      body: data.body || 'Yeni bir güncelleme var.',
      icon: '/favicon/web-app-manifest-192x192.png',
      data: { url: data.url || '/' }
    })
  );
});

self.addEventListener('notificationclick', (event) => {
  event.notification.close();
  event.waitUntil(clients.openWindow(event.notification.data?.url || '/'));
});
