// =====================================================================
//  Motor de arte procedural 16-bit — The Farmer Was Replaced (CERT)
//  Versão Eco-Print (Fundo Claro / Baixo Consumo de Tinta)
// =====================================================================

function makeRng(seed) {
  let a = seed >>> 0;
  return function () {
    a = (a + 0x6D2B79F5) >>> 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}
const pick = (R, a) => a[Math.floor(R() * a.length)];

// Paleta 16-bit: verde-esmeralda institucional + acentos agrícolas (cenoura, abóbora, solo)
const PAL = {
  bark: [
    ['#143d2b', '#1e553c', '#2b6e50', '#3b8963', '#52b788'],
    ['#103322', '#194a33', '#256347', '#337e5c', '#4ab483'],
    ['#133826', '#1e5239', '#2b6c4d', '#3b8963', '#5cc494']
  ],
  leaves: [
    ['#12402b', '#1d5e40', '#2b7d57', '#3d9e71', '#57be8d', '#74c69d'],
    ['#164d34', '#236e4b', '#349166', '#4ab483', '#6cd1a2', '#95d5b2'],
    ['#1d593e', '#2d7c58', '#41a175', '#5cc494', '#82ddb3', '#b7e4c7'],
    ['#256749', '#388c66', '#50b286', '#70d3a6', '#9ae7c3', '#c7f9cc'],
    ['#307354', '#469973', '#61bf95', '#85dfb7', '#b2f2d5', '#d8f3dc']
  ],
  buds: [
    // Cenoura / Abóbora 16-bit
    ['#7f3215', '#b54821', '#e05d2b', '#e76f51', '#f4a261', '#ffd166'],
    // Abóbora dourada
    ['#80470a', '#b36714', '#d9821e', '#f4a261', '#f9c74f', '#fff3b0'],
    // Flor / Broto esmeralda-claro
    ['#1b4332', '#2d6a4f', '#40916c', '#52b788', '#74c69d', '#b7e4c7']
  ]
};

const BAYER2 = [[0, 2], [3, 1]];

class Pix {
  constructor(ctx, g) { this.ctx = ctx; this.g = g; this.mask = null; this.alpha = 1; }
  set(gx, gy, c) {
    let a = this.alpha;
    if (this.mask) {
      const m = this.mask(gx * this.g, gy * this.g);
      if (m <= 0) return;
      a *= m;
    }
    this.ctx.globalAlpha = a;
    this.ctx.fillStyle = c;
    this.ctx.fillRect(gx * this.g, gy * this.g, this.g, this.g);
    this.ctx.globalAlpha = 1;
  }
  dot(x, y, r, ramp) {
    const g = this.g, gx0 = Math.round(x / g), gy0 = Math.round(y / g);
    const rg = Math.max(1, Math.round(r / g));
    const isArr = Array.isArray(ramp);
    const L = isArr ? ramp.length : 1;
    for (let dy = -rg; dy <= rg; dy++)
      for (let dx = -rg; dx <= rg; dx++) {
        const d2 = dx * dx + dy * dy;
        if (d2 > rg * rg + 0.35) continue;
        if (!isArr) { this.set(gx0 + dx, gy0 + dy, ramp); continue; }
        const nx = dx / (rg + 0.6), ny = dy / (rg + 0.6);
        const nz = Math.sqrt(Math.max(0, 1 - nx * nx - ny * ny));
        const light = Math.max(0, Math.min(1, (-0.42 * nx - 0.55 * ny + 0.72 * nz) * 0.65 + 0.42));
        const dither = (BAYER2[(gy0 + dy) & 1][(gx0 + dx) & 1] / 4 - 0.375) * 0.22;
        const idx = Math.max(0, Math.min(L - 1, Math.floor((light + dither) * L)));
        this.set(gx0 + dx, gy0 + dy, ramp[idx]);
      }
  }
}

function leaf(P, R, x, y, ang, size, ramp) {
  const pal = ramp || pick(R, PAL.leaves);
  const g = P.g;
  const ca = Math.cos(ang), sa = Math.sin(ang);
  const px = -sa, py = ca;
  const L = Math.max(4, Math.round(size / g));
  const W = Math.max(2, Math.round(L * 0.44));
  const gx0 = Math.round(x / g), gy0 = Math.round(y / g);
  for (let i = -1; i <= L; i++) {
    const t = Math.max(0, Math.min(1, i / L));
    const prof = Math.sin(Math.pow(t, 0.78) * Math.PI);
    const hw = Math.round(W * prof);
    for (let j = -hw - 1; j <= hw + 1; j++) {
      const gx = Math.round(gx0 + i * ca + j * px);
      const gy = Math.round(gy0 + i * sa + j * py);
      const edge = Math.abs(j) / (hw + 0.9);
      const isOutline = Math.abs(j) > hw || i === -1 || i === L;
      const isMidrib = j === 0 && i >= 0 && i < L;
      const isSideVein = !isOutline && Math.abs(j) > 0 && ((i - Math.abs(j)) % 3 === 0) && t > 0.18 && t < 0.86;
      const sunSide = j < 0 ? 0.16 : -0.10;
      const dither = (BAYER2[gy & 1][gx & 1] / 4 - 0.375) * 0.18;
      let idx;
      if (isOutline) idx = 0;
      else if (isMidrib) idx = pal.length - 1;
      else if (isSideVein) idx = Math.min(pal.length - 1, pal.length - 2);
      else {
        const shade = (1 - edge * 0.55) * 0.62 + (1 - t * 0.25) * 0.22 + sunSide + dither;
        idx = Math.max(1, Math.min(pal.length - 2, Math.floor(shade * pal.length)));
      }
      P.set(gx, gy, pal[idx]);
    }
  }
}

// Broto / Fruto agrícola 16-bit (abóbora, cenoura ou flor)
function bud(P, R, x, y, size) {
  const pal = pick(R, PAL.buds);
  const g = P.g, gx0 = Math.round(x / g), gy0 = Math.round(y / g);
  const r = Math.max(2, Math.round(size / g));
  for (let dy = -r - 1; dy <= r + 1; dy++) {
    for (let dx = -r - 1; dx <= r + 1; dx++) {
      const d = Math.sqrt(dx * dx + dy * dy);
      if (d > r + 0.6) continue;
      const rib = Math.cos(dx * 1.3) * 0.12;
      const dither = (BAYER2[(gy0 + dy) & 1][(gx0 + dx) & 1] / 4 - 0.375) * 0.15;
      let idx;
      if (d > r - 0.45) idx = 0;
      else if (d < r * 0.28) idx = pal.length - 1;
      else {
        const t = 1 - (d / r) * 0.72 + (-dx - dy) / (r * 3.5) + rib + dither;
        idx = Math.max(1, Math.min(pal.length - 2, Math.floor(t * pal.length)));
      }
      P.set(gx0 + dx, gy0 + dy, pal[idx]);
    }
  }
  P.set(gx0, gy0 - r - 1, '#40916c');
  P.set(gx0, gy0 - r - 2, '#1b4332');
}

let BUDGET = 0;
function branch(P, R, x, y, ang, len, th, depth, o) {
  if (depth <= 0 || len < 5 || BUDGET <= 0) return;
  BUDGET--;
  const steps = Math.max(4, Math.floor(len / 5));
  const step = len / steps;
  let curl = (R() - 0.5) * (o.curl || 0.06);
  const bark = o.bark || pick(R, PAL.bark);
  for (let i = 0; i < steps; i++) {
    const t = i / steps;
    ang += curl + (R() - 0.5) * (o.jit || 0.12);
    curl *= 0.98;
    x += Math.cos(ang) * step;
    y += Math.sin(ang) * step;
    const r = Math.max(1.2, th * (1 - t * 0.55));
    P.dot(x, y, r, bark);
    if (th < (o.barkTh || 6) && R() < (o.leafAlong || 0.22)) {
      const s = R() < 0.5 ? 1 : -1;
      leaf(P, R, x, y, ang + s * (0.7 + R() * 0.7), (o.leafSize || 16) * (0.65 + R() * 0.55));
    }
    if (depth > 1 && i > steps * 0.25 && R() < (o.lateral || 0.055)) {
      const s = R() < 0.5 ? 1 : -1;
      branch(P, R, x, y, ang + s * (0.5 + R() * 0.5), len * (0.42 + R() * 0.25), r * 0.68, depth - 1, o);
    }
  }
  const nFork = R() < (o.fork || 0.65) ? 2 : 1;
  for (let k = 0; k < nFork; k++) {
    const spread = nFork === 1 ? (R() - 0.5) * 0.5 : (k === 0 ? -1 : 1) * (0.32 + R() * 0.42);
    branch(P, R, x, y, ang + spread, len * (o.decay || 0.72) * (0.82 + R() * 0.3), th * 0.68, depth - 1, o);
  }
  if (depth <= 2) {
    for (let k = 0; k < 2; k++)
      leaf(P, R, x, y, ang + (R() - 0.5) * 1.6, (o.leafSize || 16) * (0.75 + R() * 0.45));
    if (R() < (o.buds || 0.42)) bud(P, R, x, y, (o.leafSize || 16) * 0.36);
  }
}

// ---------- Textos de Fundo (Sintaxe Python do jogo e expressões matemáticas do xadrez/abóbora) ----------
const FORMULAS = [
  '(x + y) % 2 == 0', 'x % 2 == 0', 'y % 2 != 0', 'N × N',
  'Bonus = n³ (n ≤ 5)', 'Bonus = 6n² (n ≥ 6)', '(0, 0) → (n−1, n−1)',
  'P(Dead_Pumpkin) ≈ 0.20', 'x ∈ {0, 1, ..., n−1}', 'y ∈ {0, 1, ..., n−1}',
  'mod(x, 2) = 0', 'f(x, y) = (x + y) mod 2', 'Grid 2D [x, y]',
  'Hay + Wood → Carrot', 'Carrot → Pumpkin', 'Grounds.Grassland → Soil',
  'while True', 'for i in range(n)', 'if / elif / else', 'def funcao():'
];

const PYCODE = [
  'while True:', 'harvest()', 'move(North)', 'move(East)', 'move(South)', 'move(West)',
  'if can_harvest():', 'for i in range(get_world_size()):', 'plant(Entities.Bush)',
  'plant(Entities.Carrot)', 'plant(Entities.Tree)', 'plant(Entities.Pumpkin)',
  'till()', 'clear()', 'change_hat(Hats.Straw_Hat)', 'get_pos_x()', 'get_pos_y()',
  'get_world_size()', 'get_ground_type()', 'Grounds.Soil', 'Grounds.Grassland',
  'Entities.Grass', 'Entities.Dead_Pumpkin', 'while not can_harvest():',
  'if get_pos_x() % 2 == 0:', 'def plantar_xadrez():', 'num_items(Items.Hay)',
  'Items.Wood', 'Items.Carrot', 'Items.Pumpkin', 'get_water() < 0.5', 'use_item(Items.Water)'
];

function rectsOverlap(a, b, pad) {
  return !(a.x + a.w + pad < b.x || b.x + b.w + pad < a.x || a.y + a.h + pad < b.y || b.y + b.h + pad < a.y);
}
function scatterTexts(ctx, R, W, H, reserved, cfg) {
  const placed = [];
  const items = [];
  const nF = cfg.nFormulas, nR = cfg.nCode;
  for (let i = 0; i < nF; i++) items.push({ t: FORMULAS[i % FORMULAS.length], kind: 'f' });
  for (let i = 0; i < nR; i++) items.push({ t: PYCODE[i % PYCODE.length], kind: 'r' });
  for (let i = items.length - 1; i > 0; i--) { const j = Math.floor(R() * (i + 1)); [items[i], items[j]] = [items[j], items[i]]; }
  for (const it of items) {
    const big = R() < 0.14;
    const size = big ? cfg.size * (1.35 + R() * 0.75) : cfg.size * (0.72 + R() * 0.45);
    ctx.font = it.kind === 'f'
      ? `italic ${Math.round(size)}px "Cambria Math", "Cambria", "Times New Roman", serif`
      : `${Math.round(size * 0.84)}px "IBM Plex Mono", "Roboto Mono", monospace`;
    const w = ctx.measureText(it.t).width, h = size;
    for (let tries = 0; tries < 60; tries++) {
      const r = { x: R() * (W - w - 40) + 20, y: R() * (H - h - 40) + 20, w, h };
      if (reserved.some(q => rectsOverlap(r, q, 14))) continue;
      if (placed.some(q => rectsOverlap(r, q, cfg.pad))) continue;
      placed.push(r);
      const a = big ? cfg.alpha * 0.65 : cfg.alpha * (0.65 + R() * 0.55);
      ctx.globalAlpha = a;
      ctx.fillStyle = it.kind === 'f' ? '#2d6a4f' : '#1b5e3c';
      ctx.textBaseline = 'top';
      ctx.fillText(it.t, r.x, r.y);
      ctx.globalAlpha = 1;
      break;
    }
  }
}

// Fundo claro (Eco-Print) com grade técnica sutil
function lightBackground(ctx, W, H, g) {
  const grd = ctx.createLinearGradient(0, 0, W * 0.3, H);
  grd.addColorStop(0, '#fbfefc');
  grd.addColorStop(0.55, '#f2f9f5');
  grd.addColorStop(1, '#e8f4ed');
  ctx.fillStyle = grd;
  ctx.fillRect(0, 0, W, H);

  ctx.strokeStyle = 'rgba(27, 107, 69, 0.065)';
  ctx.lineWidth = 2;
  for (let x = 0; x < W; x += g) { ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, H); ctx.stroke(); }
  for (let y = 0; y < H; y += g) { ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(W, y); ctx.stroke(); }
}

// =====================================================================
//  SHOWCASE DA FAZENDA 16-BIT NA CAPA (Versão Light — Economia de Tinta)
// =====================================================================
function drawFarmShowcase(ctx, box) {
  const { x, y, w, h } = box;
  const cols = 10, rows = 4;
  const pad = 28;
  const cellW = Math.floor((w - pad * 2) / cols);
  const cellH = Math.floor((h - 140) / rows);
  const startX = x + Math.floor((w - cellW * cols) / 2);
  const startY = y + 60;

  // Moldura clara da matriz agrícola (incluindo espaço inferior para as legendas das 5 fases)
  ctx.fillStyle = 'rgba(255, 255, 255, 0.95)';
  roundRect(ctx, startX - 24, startY - 24, cellW * cols + 48, cellH * rows + 152, 16);
  ctx.fill();
  ctx.strokeStyle = '#2d8a5e';
  ctx.lineWidth = 5;
  roundRect(ctx, startX - 24, startY - 24, cellW * cols + 48, cellH * rows + 152, 16);
  ctx.stroke();

  // Desenhar células (Colunas 0-1: Grama; 2-3: Arbusto; 4-5: Cenoura em solo arado; 6-7: Árvore/Cenoura Xadrez; 8-9: Abóbora 2x2 + Dead Pumpkin)
  for (let r = 0; r < rows; r++) {
    for (let c = 0; c < cols; c++) {
      const cx = startX + c * cellW;
      const cy = startY + r * cellH;
      const isSoil = c >= 4;
      // Fundo do bloco em tons pastéis suaves (Grassland claro vs Soil claro)
      ctx.fillStyle = isSoil
        ? ((r + c) % 2 === 0 ? '#ebd8c8' : '#e2cab6')
        : ((r + c) % 2 === 0 ? '#dcf3e5' : '#ccebd8');
      ctx.fillRect(cx + 4, cy + 4, cellW - 8, cellH - 8);

      // Sulcos de terra arada 16-bit sutis
      if (isSoil) {
        ctx.fillStyle = 'rgba(138, 90, 54, 0.22)';
        for (let s = 18; s < cellH - 16; s += 22) {
          ctx.fillRect(cx + 14, cy + s, cellW - 28, 6);
        }
      }

      // Borda de cada célula
      ctx.strokeStyle = isSoil ? 'rgba(156, 102, 68, 0.35)' : 'rgba(45, 106, 79, 0.28)';
      ctx.lineWidth = 2;
      ctx.strokeRect(cx + 4, cy + 4, cellW - 8, cellH - 8);

      const mx = cx + cellW / 2;
      const my = cy + cellH / 2;

      if (c < 2) {
        // Fase 1: Grama (Grass)
        ctx.fillStyle = '#1b6b45';
        ctx.fillRect(mx - 22, my - 10, 8, 28);
        ctx.fillRect(mx - 4, my - 22, 8, 40);
        ctx.fillRect(mx + 14, my - 14, 8, 32);
        ctx.fillStyle = '#40916c';
        ctx.fillRect(mx - 4, my - 22, 8, 12);
      } else if (c < 4) {
        // Fase 2: Arbusto (Bush)
        ctx.fillStyle = '#1b4332';
        ctx.fillRect(mx - 34, my - 18, 68, 42);
        ctx.fillStyle = '#2d6a4f';
        ctx.fillRect(mx - 26, my - 28, 52, 44);
        ctx.fillStyle = '#52b788';
        ctx.fillRect(mx - 16, my - 22, 24, 16);
      } else if (c < 6) {
        // Fase 3: Cenoura (Carrot)
        ctx.fillStyle = '#2d6a4f';
        ctx.fillRect(mx - 14, my - 30, 8, 18);
        ctx.fillRect(mx - 2, my - 34, 8, 22);
        ctx.fillRect(mx + 10, my - 28, 8, 16);
        ctx.fillStyle = '#d95d39';
        ctx.fillRect(mx - 16, my - 12, 32, 18);
        ctx.fillRect(mx - 10, my + 6, 20, 14);
        ctx.fillRect(mx - 4, my + 20, 8, 10);
        ctx.fillStyle = '#f4a261';
        ctx.fillRect(mx - 10, my - 8, 8, 18);
      } else if (c < 8) {
        // Fase 4: Padrão Xadrez (Árvore se (r+c)%2==0, Cenoura se ímpar)
        if ((r + c) % 2 === 0) {
          // Gotinha/halo de água (irrigação)
          ctx.fillStyle = 'rgba(58, 134, 255, 0.18)';
          ctx.fillRect(cx + 8, cy + 8, cellW - 16, cellH - 16);
          // Tronco
          ctx.fillStyle = '#7f4f24';
          ctx.fillRect(mx - 10, my + 4, 20, 28);
          // Copa 16-bit
          ctx.fillStyle = '#1b4332';
          ctx.fillRect(mx - 38, my - 28, 76, 38);
          ctx.fillStyle = '#2d6a4f';
          ctx.fillRect(mx - 28, my - 38, 56, 36);
          ctx.fillStyle = '#52b788';
          ctx.fillRect(mx - 16, my - 32, 24, 14);
        } else {
          // Cenoura companheira no xadrez
          ctx.fillStyle = '#2d6a4f';
          ctx.fillRect(mx - 8, my - 24, 16, 14);
          ctx.fillStyle = '#d95d39';
          ctx.fillRect(mx - 12, my - 10, 24, 22);
          ctx.fillRect(mx - 6, my + 12, 12, 10);
        }
      } else {
        // Fase 5: Abóbora (Nas linhas 0-1 uma Mega-Abóbora 2x2 fundida; na linha 2-3 abóboras individuais e 1 Dead_Pumpkin)
        if (r >= 2) {
          if (r === 2 && c === 9) {
            // Dead_Pumpkin (Abóbora morta acinzentada/roxa)
            ctx.fillStyle = '#5c6274';
            ctx.fillRect(mx - 26, my - 14, 52, 34);
            ctx.fillStyle = '#22223b';
            ctx.fillRect(mx - 14, my - 4, 8, 8);
            ctx.fillRect(mx + 6, my - 4, 8, 8);
          } else {
            // Abóbora individual viva
            ctx.fillStyle = '#d95d39';
            ctx.fillRect(mx - 28, my - 18, 56, 40);
            ctx.fillStyle = '#f4a261';
            ctx.fillRect(mx - 18, my - 18, 36, 40);
            ctx.fillStyle = '#ffd166';
            ctx.fillRect(mx - 6, my - 14, 12, 32);
            ctx.fillStyle = '#2d6a4f';
            ctx.fillRect(mx - 6, my - 28, 12, 10);
          }
        }
      }
    }
  }

  // Desenhar a Mega-Abóbora 2x2 fundida nas colunas 8-9, linhas 0-1
  const px = startX + 8 * cellW + 14;
  const py = startY + 14;
  const pw = cellW * 2 - 28;
  const ph = cellH * 2 - 28;
  ctx.fillStyle = '#a66c38';
  ctx.fillRect(px - 4, py - 4, pw + 8, ph + 8);
  ctx.fillStyle = '#d95d39';
  ctx.fillRect(px, py + 16, pw, ph - 16);
  ctx.fillStyle = '#f4a261';
  ctx.fillRect(px + 24, py + 16, pw - 48, ph - 16);
  ctx.fillStyle = '#ffd166';
  ctx.fillRect(px + 64, py + 24, pw - 128, ph - 32);
  ctx.fillStyle = '#2d6a4f';
  ctx.fillRect(px + pw / 2 - 16, py - 6, 32, 24);

  // Desenhar o Drone Agrícola sobrevoando a coluna 6 (Xadrez)
  const dx = startX + 6.5 * cellW;
  const dy = startY + 0.5 * cellH - 12;
  // Feixe de escaneamento do sensor
  ctx.fillStyle = 'rgba(33, 131, 85, 0.18)';
  ctx.beginPath();
  ctx.moveTo(dx - 18, dy + 16);
  ctx.lineTo(dx + 18, dy + 16);
  ctx.lineTo(dx + 54, dy + 95);
  ctx.lineTo(dx - 54, dy + 95);
  ctx.closePath();
  ctx.fill();
  // Hélices e corpo do drone 16-bit com contorno escuro para contraste no fundo claro
  ctx.fillStyle = '#1b4332';
  ctx.fillRect(dx - 50, dy - 20, 36, 10);
  ctx.fillRect(dx + 14, dy - 20, 36, 10);
  ctx.fillRect(dx - 30, dy - 10, 60, 28);
  ctx.fillStyle = '#40916c';
  ctx.fillRect(dx - 26, dy - 6, 52, 20);
  ctx.fillStyle = '#e9b44c'; // Chapéu de palha (change_hat)
  ctx.fillRect(dx - 22, dy - 20, 44, 8);
  ctx.fillRect(dx - 12, dy - 28, 24, 8);

  // Legendas das 5 fases abaixo da matriz (em cores escuras legíveis sobre fundo claro)
  const stages = [
    ['1. Grass', 'while True / if'],
    ['2. Bush', '1x3 move / 3x3 for'],
    ['3. Carrot', 'clear() / till()'],
    ['4. Tree + Water', 'def / % 2 / water'],
    ['5. Pumpkin', 'Fusão N×N']
  ];
  ctx.textAlign = 'center';
  for (let i = 0; i < 5; i++) {
    const lx = startX + (i * 2 + 1) * cellW;
    const ly = startY + rows * cellH + 48;
    ctx.font = 'bold 28px "IBM Plex Mono", "Roboto Mono", monospace';
    ctx.fillStyle = '#135637';
    ctx.fillText(stages[i][0], lx, ly);
    ctx.font = '22px "IBM Plex Mono", "Roboto Mono", monospace';
    ctx.fillStyle = '#2d6a4f';
    ctx.fillText(stages[i][1], lx, ly + 32);
  }
  ctx.textAlign = 'left';
}

function roundRect(ctx, x, y, w, h, r) {
  ctx.beginPath(); ctx.moveTo(x + r, y); ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r); ctx.arcTo(x, y + h, x, y, r); ctx.arcTo(x, y, x + w, y, r); ctx.closePath();
}
function pixelCorners(ctx, x, y, w, h, s, color) {
  for (const [cx, cy, dx, dy] of [[x, y, 1, 1], [x + w, y, -1, 1], [x, y + h, 1, -1], [x + w, y + h, -1, -1]]) {
    ctx.fillStyle = color;
    ctx.fillRect(cx - (dx < 0 ? s * 4 : 0), cy - (dy < 0 ? s : 0), s * 4, s);
    ctx.fillRect(cx - (dx < 0 ? s : 0), cy - (dy < 0 ? s * 4 : 0), s, s * 4);
    ctx.fillStyle = '#2d9364';
    ctx.fillRect(cx + dx * s - (dx < 0 ? s : 0), cy + dy * s - (dy < 0 ? s : 0), s, s);
  }
}
function drawButton16(ctx, x, y, size, baseCol, hiCol, shCol) {
  const s = Math.round(size / 5);
  ctx.fillStyle = shCol;
  ctx.fillRect(x + s, y, size - 2 * s, size);
  ctx.fillRect(x, y + s, size, size - 2 * s);
  ctx.fillStyle = baseCol;
  ctx.fillRect(x + s, y + s, size - 2 * s, size - 2 * s);
  ctx.fillRect(x + s, y, size - 2 * s, s);
  ctx.fillRect(x, y + s, s, size - 2 * s);
  ctx.fillStyle = hiCol;
  ctx.fillRect(x + s, y + s, s * 2, s);
  ctx.fillRect(x + s, y + s, s, s * 2);
}

function forest(P, R, W, H, seeds, o) {
  for (const s of seeds) { BUDGET = o.perSeed || 60; branch(P, R, s.x, s.y, s.ang, s.len, s.th, s.depth, o); }
}
function edgeSeeds(R, W, H, n, cfg) {
  const seeds = [];
  for (let i = 0; i < n; i++) {
    const t = (i + R() * 0.6) / n;
    const per = 2 * (W + H);
    let d = t * per, x, y, ang;
    if (d < W) { x = d; y = -cfg.off; ang = Math.PI / 2; }
    else if (d < W + H) { x = W + cfg.off; y = d - W; ang = Math.PI; }
    else if (d < 2 * W + H) { x = W - (d - W - H); y = H + cfg.off; ang = -Math.PI / 2; }
    else { x = -cfg.off; y = H - (d - 2 * W - H); ang = 0; }
    ang += (R() - 0.5) * 1.0;
    seeds.push({ x, y, ang, len: cfg.len * (0.75 + R() * 0.5), th: cfg.th * (0.7 + R() * 0.5), depth: cfg.depth });
  }
  return seeds;
}

// =====================================================================
//  CAPA 16-BIT (Versão Light / Eco-Print)
// =====================================================================
function drawCover(canvas, seed = 2026) {
  const W = 2480, H = 3508; canvas.width = W; canvas.height = H;
  const ctx = canvas.getContext('2d');
  const R = makeRng(seed);
  lightBackground(ctx, W, H, 56);

  const titleBox = { x: 220, y: 680, w: 2040, h: 1280 };
  const farmBox = { x: 220, y: 2060, w: 2040, h: 900 };
  const logoBand = { x: 0, y: 3110, w: W, h: H - 3110 };

  const P = new Pix(ctx, 7);
  P.alpha = 0.55;
  const inRect = (X, Y, r) => X > r.x && X < r.x + r.w && Y > r.y && Y < r.y + r.h;
  P.mask = (X, Y) => (inRect(X, Y, titleBox) ? 0 : inRect(X, Y, farmBox) ? 0.08 : inRect(X, Y, logoBand) ? 0.22 : 1);
  const opts = { curl: 0.02, jit: 0.045, lateral: 0.022, fork: 0.52, decay: 0.72, leafAlong: 0.048, leafSize: 44, barkTh: 30, buds: 0.30, perSeed: 68 };
  forest(P, R, W, H, edgeSeeds(R, W, H, 10, { off: 60, len: 430, th: 36, depth: 5 }), opts);
  P.mask = null;
  P.alpha = 1;

  scatterTexts(ctx, R, W, H, [titleBox, farmBox, logoBand], { nFormulas: 65, nCode: 85, size: 30, alpha: 0.25, pad: 26 });

  // Showcase visual da fazenda 16-bit (5 plantas + drone em fundo claro)
  drawFarmShowcase(ctx, farmBox);

  // Caixa de título (janela 16-bit com fundo claro econômico para impressão)
  ctx.fillStyle = 'rgba(255, 255, 255, 0.95)';
  roundRect(ctx, titleBox.x, titleBox.y, titleBox.w, titleBox.h, 18);
  ctx.fill();
  ctx.strokeStyle = '#218355';
  ctx.lineWidth = 6;
  roundRect(ctx, titleBox.x, titleBox.y, titleBox.w, titleBox.h, 18);
  ctx.stroke();
  ctx.strokeStyle = 'rgba(33, 131, 85, 0.32)';
  ctx.lineWidth = 2;
  roundRect(ctx, titleBox.x + 16, titleBox.y + 16, titleBox.w - 32, titleBox.h - 32, 10);
  ctx.stroke();
  pixelCorners(ctx, titleBox.x - 10, titleBox.y - 10, titleBox.w + 20, titleBox.h + 20, 8, '#135637');

  // Barra superior da janela com degradê verde intenso
  const tbGrad = ctx.createLinearGradient(titleBox.x, titleBox.y, titleBox.x + titleBox.w, titleBox.y);
  tbGrad.addColorStop(0, '#135637');
  tbGrad.addColorStop(0.55, '#218355');
  tbGrad.addColorStop(1, '#34a06e');
  ctx.fillStyle = tbGrad;
  ctx.fillRect(titleBox.x + 5, titleBox.y + 5, titleBox.w - 10, 82);
  ctx.fillStyle = '#135637';
  ctx.fillRect(titleBox.x + 5, titleBox.y + 85, titleBox.w - 10, 3);
  [
    ['#ef476f', '#ff8fa3', '#9e1939'],
    ['#ffd166', '#ffea9f', '#b5830a'],
    ['#74c69d', '#b7e4c7', '#1b4332']
  ].forEach(([b, h, s], i) => drawButton16(ctx, titleBox.x + 50 + i * 56, titleBox.y + 30, 30, b, h, s));
  ctx.font = 'bold 36px "IBM Plex Mono", "Roboto Mono", monospace';
  ctx.fillStyle = '#ffffff';
  ctx.textAlign = 'center';
  ctx.textBaseline = 'middle';
  ctx.fillText('~/fazenda_automatizada/conquistas.py  —  Mobile Edition', W / 2, titleBox.y + 46);

  ctx.textBaseline = 'alphabetic';
  ctx.font = 'bold 90px "Space Grotesk", "IBM Plex Sans", "Roboto", sans-serif';
  ctx.fillStyle = '#1b4332';
  ctx.fillText('CADERNO DE CONQUISTAS E DESAFIOS', W / 2, titleBox.y + 250);

  const tg = ctx.createLinearGradient(350, 0, 2130, 0);
  tg.addColorStop(0, '#0f5233');
  tg.addColorStop(0.55, '#1e7e50');
  tg.addColorStop(1, '#c85a17');
  ctx.font = 'bold 148px "Space Grotesk", "IBM Plex Sans", "Roboto", sans-serif';
  ctx.fillStyle = tg;
  ctx.fillText('THE FARMER', W / 2, titleBox.y + 440);
  ctx.fillText('WAS REPLACED', W / 2, titleBox.y + 605);

  // Pílula "> while True: harvest()" 16-bit em tom claro
  ctx.font = 'bold 68px "IBM Plex Mono", "Roboto Mono", monospace';
  const rText = '> while True: harvest()';
  const rTextW = ctx.measureText(rText).width;
  const cursorGap = 24;
  const cursorW = 28;
  const padX = 48;
  const pw = rTextW + cursorGap + cursorW + padX * 2;
  const pillX = W / 2 - pw / 2, pillY = titleBox.y + 665, pillH = 128;
  ctx.fillStyle = '#e8f6ee';
  ctx.fillRect(pillX, pillY, pw, pillH);
  ctx.fillStyle = '#2d8a5e';
  ctx.fillRect(pillX, pillY, pw, 5);
  ctx.fillRect(pillX, pillY, 5, pillH);
  ctx.fillStyle = '#135637';
  ctx.fillRect(pillX, pillY + pillH - 5, pw, 5);
  ctx.fillRect(pillX + pw - 5, pillY, 5, pillH);
  ctx.textAlign = 'left';
  ctx.fillStyle = '#0d3b26';
  ctx.fillText(rText, pillX + padX, titleBox.y + 752);
  const curX = pillX + padX + rTextW + cursorGap, curY = titleBox.y + 692;
  ctx.fillStyle = '#d96b27';
  ctx.fillRect(curX, curY, cursorW, 74);

  ctx.textAlign = 'center';
  ctx.fillStyle = 'rgba(33, 131, 85, 0.35)';
  ctx.fillRect(titleBox.x + 180, titleBox.y + 845, titleBox.w - 360, 3);
  ctx.font = '52px "IBM Plex Sans", "Roboto", sans-serif';
  ctx.fillStyle = '#1e553c';
  ctx.fillText('Introdução Colaborativa à Lógica de Programação e Algoritmos', W / 2, titleBox.y + 940);
  ctx.font = 'bold 58px "IBM Plex Sans", "Roboto", sans-serif';
  ctx.fillStyle = '#0d3b26';
  ctx.fillText('Prof. Nícolas Chenquel Nogueira', W / 2, titleBox.y + 1065);
  ctx.font = '46px "IBM Plex Sans", "Roboto", sans-serif';
  ctx.fillStyle = '#2d6a4f';
  ctx.fillText('Ciências da Natureza  •  Ensino Fundamental', W / 2, titleBox.y + 1155);
  ctx.textAlign = 'left';

  // Faixa inferior leve para o logotipo da escola (CERT)
  const lg = ctx.createLinearGradient(0, logoBand.y - 80, 0, H);
  lg.addColorStop(0, 'rgba(232, 244, 237, 0)');
  lg.addColorStop(0.35, 'rgba(232, 244, 237, 0.85)');
  lg.addColorStop(1, 'rgba(220, 240, 229, 0.95)');
  ctx.fillStyle = lg;
  ctx.fillRect(0, logoBand.y - 80, W, H - logoBand.y + 80);
  ctx.fillStyle = 'rgba(33, 131, 85, 0.45)';
  ctx.fillRect(320, logoBand.y, W - 640, 3);
}

// =====================================================================
//  ORNAMENTOS LATERAIS 16-bit COM FADE TRANSPARENTE NO MIOLO
// =====================================================================
function drawMargin(canvas, seed, side) {
  const W = 1240, H = 1754; canvas.width = W; canvas.height = H;   // A4 @150 dpi
  const ctx = canvas.getContext('2d');
  ctx.clearRect(0, 0, W, H);
  const R = makeRng(seed * 9973 + (side === 'left' ? 17 : 3));
  ctx.save();
  if (side === 'left') { ctx.translate(W, 0); ctx.scale(-1, 1); }
  const P = new Pix(ctx, 3);
  const style = Math.floor(R() * 3);
  const o = [
    { curl: 0.05, jit: 0.14, lateral: 0.05, fork: 0.45, decay: 0.7, leafAlong: 0.28, leafSize: 19, barkTh: 9, buds: 0.45 },
    { curl: 0.03, jit: 0.11, lateral: 0.06, fork: 0.65, decay: 0.72, leafAlong: 0.12, leafSize: 16, barkTh: 9, buds: 0.35 },
    { curl: 0.06, jit: 0.15, lateral: 0.04, fork: 0.5, decay: 0.68, leafAlong: 0.20, leafSize: 17, barkTh: 9, buds: 0.65 }
  ][style];

  const stems = 1 + (R() < 0.35 ? 1 : 0);
  for (let s = 0; s < stems; s++) {
    let x = W - (12 + R() * 26), y = -50 - R() * 80;
    const x0 = x;
    let ang = Math.PI / 2 + (R() - 0.5) * 0.22;
    const th0 = s === 0 ? 8 + R() * 3.5 : 5.5 + R() * 2;
    const f1 = 0.004 + R() * 0.006, f2 = 0.011 + R() * 0.01, ph = R() * 6.28, amp = 0.16 + R() * 0.18;
    const yEnd = s === 0 ? H + 80 : H * (0.45 + R() * 0.4);
    let k = 0, nextSprout = 16 + Math.floor(R() * 22);
    const stemCol = pick(R, PAL.bark);
    while (y < yEnd && x < W + 60) {
      ang = Math.PI / 2 + amp * Math.sin(y * f1 + ph) * 0.7 + 0.2 * Math.sin(y * f2 + ph * 2) + Math.max(-0.4, Math.min(0.4, (x - x0) * 0.008));
      if (s === 1 && y > yEnd - 200) ang -= 0.5;
      ang = Math.max(0.2, Math.min(Math.PI - 0.2, ang));
      x += Math.cos(ang) * 4; y += Math.sin(ang) * 4;
      P.dot(x, y, th0, stemCol);
      if (++k >= nextSprout) {
        k = 0; nextSprout = 18 + Math.floor(R() * 36);
        const inward = R() < 0.65;
        BUDGET = 14;
        if (inward) {
          const up = R() < 0.5 ? -1 : 1;
          const invade = R() < 0.12;
          const len = invade ? 55 + R() * 40 : 25 + R() * 35;
          branch(P, R, x, y, Math.PI + up * (0.35 + R() * 0.65), len, th0 * 0.52, invade ? 3 : 2, o);
        } else {
          branch(P, R, x, y, (R() - 0.5) * 1.1, 24 + R() * 30, th0 * 0.45, 2, o);
        }
      }
      if (R() < 0.04) leaf(P, R, x, y, Math.PI + (R() - 0.5) * 2.2, o.leafSize);
    }
  }
  ctx.font = '17px "IBM Plex Mono", "Roboto Mono", monospace';
  const shortCmds = PYCODE.filter(c => c.length <= 16);
  for (let i = 0; i < 3; i++) {
    const t = pick(R, shortCmds);
    ctx.save(); ctx.translate(W - 14 - R() * 38, 200 + R() * (H - 400));
    if (side === 'left') ctx.scale(-1, 1);
    ctx.rotate(-Math.PI / 2); ctx.globalAlpha = 0.34; ctx.fillStyle = '#2d6a4f';
    ctx.textAlign = 'center'; ctx.fillText(t, 0, 0); ctx.restore();
  }
  ctx.restore();

  ctx.globalCompositeOperation = 'destination-in';
  const gx0 = side === 'left' ? 38 : W - 38;
  const gx1 = side === 'left' ? 115 : W - 115;
  const grd = ctx.createLinearGradient(gx0, 0, gx1, 0);
  grd.addColorStop(0, 'rgba(0,0,0,0.85)');
  grd.addColorStop(0.55, 'rgba(0,0,0,0.35)');
  grd.addColorStop(1, 'rgba(0,0,0,0.0)');
  ctx.fillStyle = grd; ctx.fillRect(0, 0, W, H);
  ctx.globalCompositeOperation = 'source-over';
}

window.__exports = {};
window.__done = false;
window.run = function () {
  const c = document.createElement('canvas');
  drawCover(c); window.__exports['cover'] = c.toDataURL('image/png');
  for (let i = 1; i <= 15; i++) {
    drawMargin(c, i, 'left');  window.__exports['left_' + i]  = c.toDataURL('image/png');
    drawMargin(c, i, 'right'); window.__exports['right_' + i] = c.toDataURL('image/png');
  }
  window.__done = true;
};
