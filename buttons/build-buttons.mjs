// Renders the button pictures from the Ateo "A" into both engine folders.
// Run: npm install && node buttons/build-buttons.mjs
import sharp from 'sharp';
import { mkdirSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), '..');
const OUT = [path.join(ROOT, 'unity/MoreGames/Buttons'), path.join(ROOT, 'godot/addons/more_games/buttons')];
const DARK = '#15171c';
const LIGHT = '#ffffff';

// The A as the Ateo tools draw it: two strokes and the crossbar, with the soft shade where the crossbar passes under.
const A = (color, x, y, size) => `<svg x="${x}" y="${y}" width="${size}" height="${size}" viewBox="114 74 280 348" fill="none" stroke-linecap="round" stroke-linejoin="round" stroke-width="38">
  <defs><linearGradient id="shade" gradientUnits="userSpaceOnUse" x1="148" y1="222.6" x2="369.5" y2="398"><stop offset=".06" stop-opacity="0"/><stop offset=".15" stop-opacity="0.27"/><stop offset=".27" stop-opacity="0.32"/><stop offset=".37" stop-opacity="0.16"/><stop offset=".47" stop-opacity="0"/></linearGradient></defs>
  <path d="M148 222.6L369.5 398" stroke="${color}"/><path d="M148 222.6L369.5 398" stroke="url(#shade)"/><path d="M138 398L254.5 98L369.5 398" stroke="${color}"/></svg>`;

// Square icon: rounded square, the A in the middle.
const icon = (bg, fg, s) => `<svg xmlns="http://www.w3.org/2000/svg" width="${s}" height="${s}">
  <rect width="${s}" height="${s}" rx="${s * 0.22}" fill="${bg}"${bg === LIGHT ? ` stroke="#d9dbe0" stroke-width="${Math.max(1, s / 64)}"` : ''}/>
  ${A(fg, s * 0.18, s * 0.18, s * 0.64)}</svg>`;

// Wide button at 2x: the A and the words "More games".
const wide = (bg, fg) => `<svg xmlns="http://www.w3.org/2000/svg" width="384" height="96">
  <rect width="384" height="96" rx="24" fill="${bg}"${bg === LIGHT ? ' stroke="#d9dbe0" stroke-width="2"' : ''}/>
  ${A(fg, 26, 18, 60)}
  <text x="104" y="60" font-family="Helvetica Neue, Helvetica, Arial, sans-serif" font-size="34" font-weight="600" fill="${fg}">More games</text></svg>`;

const pictures = [];
for (const s of [64, 128, 256]) {
  pictures.push([`more-games-dark-${s}.png`, icon(DARK, LIGHT, s)]);
  pictures.push([`more-games-light-${s}.png`, icon(LIGHT, DARK, s)]);
}
pictures.push(['more-games-wide-dark.png', wide(DARK, LIGHT)]);
pictures.push(['more-games-wide-light.png', wide(LIGHT, DARK)]);

for (const dir of OUT) {
  mkdirSync(dir, { recursive: true });
  for (const [name, svg] of pictures) await sharp(Buffer.from(svg)).png().toFile(path.join(dir, name));
}
console.log(`${pictures.length} pictures in ${OUT.length} folders`);
