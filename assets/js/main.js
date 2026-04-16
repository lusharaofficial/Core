// Main JS fallback for the site
// Ensures a global BASE_URL is available and provides lightweight helpers.
(function(){
  try {
    // If server injected BASE_URL into a script tag earlier, keep it.
    if (window.BASE_URL) return;
    // Try to infer base URL from an existing stylesheet link
    var link = document.querySelector('link[href*="assets/css/lushara-v2.css"]') || document.querySelector('link[href*="assets/css/style.css"]');
    if (link) {
      var href = link.getAttribute('href');
      // strip trailing assets path
      var base = href.replace(/assets\/(css|js)\/.*$/,'');
      window.BASE_URL = base || '/';
    } else {
      window.BASE_URL = '/';
    }
  } catch(e){
    window.BASE_URL = '/';
  }
})();

// Small DOM-ready helper
window.domReady = function(fn){
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', fn);
  else fn();
};

// Optionally kick off any site-wide behaviors
window.domReady(function(){
  // if lushara-home exists, allow it to initialize itself; otherwise this file remains a safe stub.
  if (typeof initLushara === 'function') {
    try { initLushara(); } catch(e) { console.warn('initLushara failed', e); }
  }
});
