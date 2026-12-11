// Regenerates the README badges, palette card and port list from the palette
// and the port package metadata. Run with --check to fail when they are stale.
import { sageveil } from '@sageveil/palette';
import { readdir, readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const workspaceRoot = path.resolve(
  path.dirname(fileURLToPath(import.meta.url)),
  '../..',
);
const readmePath = path.join(workspaceRoot, 'README.md');
const paletteCardPath = path.join(workspaceRoot, 'assets/palette.svg');
const check = process.argv.includes('--check');

const { ansi, extras } = sageveil;
const ansiNames = [
  'black',
  'red',
  'green',
  'yellow',
  'blue',
  'magenta',
  'cyan',
  'white',
];
const extraNames = [
  'surface',
  'overlay',
  'highlight',
  'border',
  'muted',
  'dim',
];
const roles = { green: 'primary', magenta: 'secondary' };
const categories = [
  ['terminal', 'Terminals'],
  ['editor', 'Editors'],
  ['cli', 'CLI tools'],
  ['app', 'Apps'],
  ['web', 'Web'],
];
const bare = (hex) => hex.slice(1).toUpperCase();

async function readPorts() {
  const portsRoot = path.join(workspaceRoot, 'packages/ports');
  const entries = await readdir(portsRoot, { withFileTypes: true });
  const ports = [];
  for (const entry of entries.filter((item) => item.isDirectory())) {
    const pkg = JSON.parse(
      await readFile(path.join(portsRoot, entry.name, 'package.json'), 'utf8'),
    );
    const tag = pkg.sageveil?.tags?.[0];
    if (!categories.some(([name]) => name === tag)) {
      throw new Error(
        `packages/ports/${entry.name}: sageveil.tags must be one of ${categories.map(([name]) => name).join(', ')}`,
      );
    }
    ports.push({
      slug: entry.name,
      displayName: pkg.sageveil.displayName ?? entry.name,
      tag,
    });
  }
  return ports.sort((a, b) =>
    a.displayName.localeCompare(b.displayName, 'en', { sensitivity: 'base' }),
  );
}

function paletteCard() {
  const chip = { width: 96, height: 56, gap: 12 };
  const pad = 32;
  const labelWidth = 72;
  const rowHeight = chip.height + 66;
  const top = pad + 20;
  const rows = [
    ['base', ansiNames.map((name) => [name, ansi.base[name]])],
    ['bright', ansiNames.map((name) => [name, ansi.bright[name]])],
    ['extras', extraNames.map((name) => [name, extras[name]])],
  ];
  const width =
    pad * 2 +
    labelWidth +
    ansiNames.length * chip.width +
    (ansiNames.length - 1) * chip.gap;
  const height = top + rows.length * rowHeight - 26 + pad;
  const chipX = (index) => pad + labelWidth + index * (chip.width + chip.gap);
  const text = (x, y, size, fill, content, extra = '') =>
    `  <text x="${x}" y="${y}" font-size="${size}" fill="${fill}"${extra}>${content}</text>`;

  const lines = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-labelledby="title">`,
    '  <title id="title">The sageveil palette</title>',
    `  <rect x="0.5" y="0.5" width="${width - 1}" height="${height - 1}" rx="16" fill="${extras.surface}" stroke="${extras.highlight}"/>`,
    `  <g font-family="ui-monospace, SFMono-Regular, Menlo, Consolas, monospace" text-anchor="middle">`,
  ];
  for (const [name, role] of Object.entries(roles)) {
    const x = chipX(ansiNames.indexOf(name)) + chip.width / 2;
    lines.push(text(x, top - 12, 12, ansi.base[name], role));
  }
  rows.forEach(([label, colors], row) => {
    const y = top + row * rowHeight;
    lines.push(
      text(
        pad,
        y + chip.height / 2 + 5,
        13,
        extras.dim,
        label,
        ' text-anchor="start"',
      ),
    );
    colors.forEach(([name, hex], index) => {
      const x = chipX(index);
      lines.push(
        `  <rect x="${x}" y="${y}" width="${chip.width}" height="${chip.height}" rx="8" fill="${hex}" stroke="${extras.highlight}"/>`,
        text(
          x + chip.width / 2,
          y + chip.height + 22,
          14,
          ansi.base.white,
          name,
        ),
        text(
          x + chip.width / 2,
          y + chip.height + 40,
          12,
          extras.muted,
          `#${bare(hex)}`,
        ),
      );
    });
  });
  lines.push('  </g>', '</svg>', '');
  return lines.join('\n');
}

function markdownTable(header, rows) {
  const widths = header.map((cell, column) =>
    Math.max(cell.length, ...rows.map((row) => row[column].length)),
  );
  const line = (cells) =>
    `| ${cells.map((cell, column) => cell.padEnd(widths[column])).join(' | ')} |`;
  return [
    line(header),
    line(widths.map((width) => '-'.repeat(width))),
    ...rows.map(line),
  ].join('\n');
}

function badges(ports) {
  const badge = (href, label, message, color, alt) =>
    `  <a href="${href}"><img src="https://img.shields.io/badge/${label}-${message}-${bare(color)}?style=flat-square&amp;labelColor=${bare(extras.surface)}" alt="${alt}" /></a>`;
  return [
    '<p align="center">',
    badge(
      'https://sageveil.github.io/sageveil/',
      'live_preview',
      'sageveil.github.io',
      ansi.base.green,
      'Live preview',
    ),
    badge(
      '#-ports',
      'ports',
      String(ports.length),
      ansi.base.magenta,
      `${ports.length} ports`,
    ),
    `  <a href="https://www.npmjs.com/package/@sageveil/palette"><img src="https://img.shields.io/npm/v/%40sageveil%2Fpalette?style=flat-square&amp;label=palette&amp;labelColor=${bare(extras.surface)}&amp;color=${bare(extras.muted)}" alt="@sageveil/palette on npm" /></a>`,
    '</p>',
  ].join('\n');
}

function palette() {
  const code = (hex) => `\`#${bare(hex)}\``;
  return [
    '<p align="center">',
    '  <img src="assets/palette.svg" alt="The sageveil palette: base, bright and extra colors with their hex values" width="90%" />',
    '</p>',
    '',
    '<details>',
    '<summary>Hex values</summary>',
    '',
    markdownTable(
      ['Color', 'Base', 'Bright'],
      ansiNames.map((name) => [
        name,
        code(ansi.base[name]),
        code(ansi.bright[name]),
      ]),
    ),
    '',
    markdownTable(
      ['Extra', 'Value'],
      extraNames.map((name) => [name, code(extras[name])]),
    ),
    '',
    '</details>',
  ].join('\n');
}

function portList(ports) {
  const rows = categories.map(([tag, title]) => {
    const links = ports
      .filter((port) => port.tag === tag)
      .map(
        (port) =>
          `<a href="https://github.com/sageveil/${port.slug}">${port.displayName}</a>`,
      )
      .join(' · ');
    return `  <tr><td><b>${title}</b></td><td>${links}</td></tr>`;
  });
  return [
    '',
    `Sageveil already grows in **${ports.length}** places, each with a ready-to-use repository:`,
    '',
    '<table>',
    ...rows,
    '</table>',
  ].join('\n');
}

function replaceBlock(text, name, content) {
  const start = `<!-- ${name}:start -->`;
  const end = `<!-- ${name}:end -->`;
  const from = text.indexOf(start);
  const to = text.indexOf(end);
  if (from === -1 || to < from) {
    throw new Error(`README.md is missing the ${start} and ${end} markers`);
  }
  return `${text.slice(0, from + start.length)}\n${content}\n${text.slice(to)}`;
}

const ports = await readPorts();
let readme = await readFile(readmePath, 'utf8');
readme = replaceBlock(readme, 'badges', badges(ports));
readme = replaceBlock(readme, 'palette', palette());
readme = replaceBlock(readme, 'ports', portList(ports));
const outputs = [
  [readmePath, readme],
  [paletteCardPath, paletteCard()],
];

const stale = [];
for (const [file, content] of outputs) {
  const current = await readFile(file, 'utf8').catch(() => '');
  if (current === content) continue;
  stale.push(path.relative(workspaceRoot, file));
  if (!check) await writeFile(file, content);
}
if (check && stale.length > 0) {
  console.error(`Out of date: ${stale.join(', ')}. Run \`just readme\`.`);
  process.exit(1);
}
console.log(
  stale.length > 0 ? `Updated ${stale.join(', ')}` : 'README is up to date',
);
