// Həmişə şəbəkədən götürür; internet yoxdursa qısa mesaj göstərir.
self.addEventListener('fetch', e => {
  if (e.request.mode !== 'navigate') return;
  e.respondWith(fetch(e.request).catch(() => new Response('<meta charset="utf-8"><p>İnternet yoxdur. Qoşulub yenidən aç.</p>', { headers: { 'Content-Type': 'text/html; charset=utf-8' } })));
});
