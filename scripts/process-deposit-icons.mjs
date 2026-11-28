import sharp from 'sharp';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const imgsDir = path.join(path.dirname(fileURLToPath(import.meta.url)), '..', 'static', 'imgs');

const pairs = [
  ['deposit-clock-src.jpg', 'deposit-clock.png'],
  ['deposit-refresh-src.jpg', 'deposit-refresh.png'],
  ['deposit-low-src.jpg', 'deposit-low.png'],
  ['deposit-coins-src.jpg', 'deposit-coins.png'],
];

function shouldClear(r, g, b) {
  if (r <= 18 && g <= 18 && b <= 18) return true;
  if (r >= 245 && g >= 245 && b >= 245) return true;
  const avg = (r + g + b) / 3;
  const maxDiff = Math.max(Math.abs(r - g), Math.abs(g - b), Math.abs(r - b));
  // 灰白棋盘格、浅灰水印字
  if (maxDiff <= 15 && avg >= 165 && avg <= 252) return true;
  if (maxDiff <= 8 && avg >= 140 && avg <= 252) return true;
  return false;
}

for (const [srcName, outName] of pairs) {
  const input = path.join(imgsDir, srcName);
  if (!fs.existsSync(input)) {
    console.warn('missing', srcName);
    continue;
  }
  const { data, info } = await sharp(input).ensureAlpha().raw().toBuffer({ resolveWithObject: true });
  for (let i = 0; i < data.length; i += 4) {
    const r = data[i];
    const g = data[i + 1];
    const b = data[i + 2];
    if (shouldClear(r, g, b)) data[i + 3] = 0;
  }
  const outPath = path.join(imgsDir, outName);
  await sharp(data, { raw: { width: info.width, height: info.height, channels: 4 } }).png().toFile(outPath);
  console.log('ok', outName);
}
