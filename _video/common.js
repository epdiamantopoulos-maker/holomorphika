// Κοινά εργαλεία των βίντεο: ομαλές μεταβάσεις, σκηνές, μιγαδικό επίπεδο, κάρτα τέλους.
const ease = x => x < 0 ? 0 : x > 1 ? 1 : x * x * (3 - 2 * x);
const fadeIn = (t, a, d = 0.4) => ease((t - a) / d);
const lerp = (a, b, s) => a + (b - a) * s;
const $ = id => document.getElementById(id);
// scenes: [[id, αρχή, τέλος], ...]· κάθε σκηνή μπαίνει και βγαίνει με ομαλή μετάβαση
function showScenes(t, scenes) {
  for (const [id, a, b] of scenes) {
    const el = $(id);
    el.style.opacity = Math.min(ease((t - a) / 0.4), ease((b - t) / 0.4));
    el.style.transform = `translateY(${(1 - ease((t - a) / 0.5)) * 30}px)`;
  }
}
// μιγαδικό επίπεδο με ίσες κλίμακες: κέντρο (cx, cy) σε pixel, s pixel ανά μονάδα
function plane(svg, cx, cy, s, rx, ry, labels = true) {
  const X = x => cx + s * x, Y = y => cy - s * y;
  let h = "";
  for (let k = Math.ceil(-rx); k <= rx; k++) if (k) h += `<line x1="${X(k)}" x2="${X(k)}" y1="${Y(ry)}" y2="${Y(-ry)}" stroke="#ece9f4" stroke-width="2"/>`;
  for (let k = Math.ceil(-ry); k <= ry; k++) if (k) h += `<line y1="${Y(k)}" y2="${Y(k)}" x1="${X(-rx)}" x2="${X(rx)}" stroke="#ece9f4" stroke-width="2"/>`;
  h += `<line x1="${X(-rx)}" x2="${X(rx)}" y1="${Y(0)}" y2="${Y(0)}" stroke="#a8a3bd" stroke-width="3"/>`;
  h += `<line x1="${X(0)}" x2="${X(0)}" y1="${Y(ry)}" y2="${Y(-ry)}" stroke="#a8a3bd" stroke-width="3"/>`;
  if (labels) h += `<text x="${X(rx) - 10}" y="${Y(0) + 42}" text-anchor="end" font-size="34" fill="#8f8aa6">Re</text><text x="${X(0) + 14}" y="${Y(ry) + 34}" font-size="34" fill="#8f8aa6">Im</text>`;
  svg.innerHTML = h;
  return {X, Y};
}
// μικρός βοηθός για στοιχεία SVG
function svgEl(parent, tag, attrs) {
  const e = document.createElementNS("http://www.w3.org/2000/svg", tag);
  for (const k in attrs) e.setAttribute(k, attrs[k]);
  parent.appendChild(e); return e;
}
// κάρτα τέλους με το λογότυπο· line = η φράση πάνω από το holomorphika.com
function endCard(id, line) {
  const d = document.createElement("div"); d.className = "scene"; d.id = id;
  d.innerHTML = `<svg width="260" height="260" viewBox="0 0 64 64" style="position:absolute;left:80px;top:380px">
      <circle cx="32" cy="32" r="30" fill="#5b4b8a"/>
      <line x1="10" y1="34" x2="54" y2="34" stroke="#fff" stroke-opacity="0.45" stroke-width="1.5"/>
      <line x1="32" y1="12" x2="32" y2="56" stroke="#fff" stroke-opacity="0.45" stroke-width="1.5"/>
      <circle cx="32" cy="34" r="15" fill="none" stroke="#fff" stroke-width="2.5"/>
      <path d="M 47 34 A 15 15 0 0 0 32 19" fill="none" stroke="#f28e2b" stroke-width="3.5" stroke-linecap="round"/>
      <circle cx="47" cy="34" r="3.2" fill="#fff"/><circle cx="32" cy="19" r="4.2" fill="#f28e2b"/></svg>
    <div style="position:absolute;left:80px;right:160px;top:700px;display:flex;flex-direction:column;gap:36px">
      <div class="big" style="position:static">Holomorphika</div>
      <div class="mid" style="position:static">${line}</div>
      <div class="mid hl" style="position:static;font-weight:800">holomorphika.com</div>
      <div class="mid" style="position:static;color:#5b4b8a">🔗 Σύνδεσμος στο προφίλ</div>
    </div>`;
  document.body.appendChild(d);
}
