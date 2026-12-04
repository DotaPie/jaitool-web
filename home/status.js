// Shows on the Demo tile whether demo.jaitool.com answers: on load, then at most every 30 s while the page is visible.
// Cloudflare adds the header that lets this page read /health/, and rate-limits it to 4 requests per 10 s per address.
(function () {
  const status = document.querySelector("[data-demo-status]");
  if (!status) return;
  const text = status.querySelector(".status-text");
  const HEALTH = "https://demo.jaitool.com/health/";
  const EVERY = 30000;
  const TIMEOUT = 8000;
  let last = 0;

  function show(up) {
    status.dataset.state = up ? "up" : "down";
    text.textContent = up ? "Running" : "Down";
  }

  async function check() {
    const abort = new AbortController();
    const timer = setTimeout(() => abort.abort(), TIMEOUT);
    try {
      const response = await fetch(HEALTH, { cache: "no-store", signal: abort.signal });
      show(response.ok && (await response.text()).trim() === "ok");
    } catch (error) {
      show(false);
    } finally {
      clearTimeout(timer);
    }
  }

  // Never more often than EVERY, however often the tab is switched back to, or the rate limit would read as Down.
  function due() {
    if (document.hidden || Date.now() - last < EVERY) return;
    last = Date.now();
    check();
  }

  status.hidden = false;
  due();
  setInterval(due, 5000);
  document.addEventListener("visibilitychange", due);
})();
