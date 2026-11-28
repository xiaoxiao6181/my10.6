import sharp from 'sharp';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const imgsDir = path.join(__dirname, '..', 'static', 'imgs');

const files = [
  'deposit-clock.png',
  'deposit-refresh.png',
  'deposit-low.png',
  'deposit-coins.png',
  'lang-globe.png',
];

const WHITE_THRESHOLD = 248;
const BLACK_THRESHOLD = 18;

async function stripFlatBackground(file) {
  const input = path.join(imgsDir, file);
  if (!fs.existsSync(input)) {
    console.warn('skip missing', file);
    return;
  }

  const { data, info } = await sharp(input).ensureAlpha().raw().toBuffer({ resolveWithObject: true });

  for (let i = 0; i < data.length; i += 4) {
    const r = data[i];
    const g = data[i + 1];
    const b = data[i + 2];
  const isWhite = r >= WHITE_THRESHOLD && g >= WHITE_THRESHOLD && b >= WHITE_THRESHOLD;
    const isBlack = r <= BLACK_THRESHOLD && g <= BLACK_THRESHOLD && b <= BLACK_THRESHOLD;
    if (isWhite || isBlack) {
      data[i + 3] = 0;
    }
  }

  const tmp = input + '.tmp.png';
  await sharp(data, {
    raw: { width: info.width, height: info.height, channels: 4 },
  })
    .png()
    .toFile(tmp);
  fs.copyFileSync(tmp, input);
  fs.unlinkSync(tmp);

  console.log('ok', file);
}

for (const file of files) {
  await stripFlatBackground(file);
}
