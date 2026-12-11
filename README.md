<p align="center">
    <img src="https://raw.githubusercontent.com/sageveil/sageveil/refs/heads/main/assets/sageveil-logo.png" width="80" />
    <h2 align="center">sageveil</h2>
</p>

<!-- badges:start -->
<p align="center">
  <a href="https://sageveil.github.io/sageveil/"><img src="https://img.shields.io/badge/live_preview-sageveil.github.io-7F8660?style=flat-square&amp;labelColor=181D1A" alt="Live preview" /></a>
  <a href="#-ports"><img src="https://img.shields.io/badge/ports-29-927D8F?style=flat-square&amp;labelColor=181D1A" alt="29 ports" /></a>
  <a href="https://www.npmjs.com/package/@sageveil/palette"><img src="https://img.shields.io/npm/v/%40sageveil%2Fpalette?style=flat-square&amp;label=palette&amp;labelColor=181D1A&amp;color=8A928B" alt="@sageveil/palette on npm" /></a>
</p>
<!-- badges:end -->

<p align="center"><b>A minimalist, low-contrast, green-tinted colorscheme.</b><br/>Easy on the eyes. Quiet by design. Grown from one palette, ported everywhere. 🌱</p>

<p align="center">
    <img src="https://raw.githubusercontent.com/sageveil/sageveil/refs/heads/main/assets/sageveil-preview.png" width="90%" />
</p>

## 🎨 The palette

One source of truth. Every port grows from these colors.

<!-- palette:start -->
<p align="center">
  <img src="assets/palette.svg" alt="The sageveil palette: base, bright and extra colors with their hex values" width="90%" />
</p>

<details>
<summary>Hex values</summary>

| Color   | Base      | Bright    |
| ------- | --------- | --------- |
| black   | `#0F120F` | `#6F7B6F` |
| red     | `#A07868` | `#B88E7B` |
| green   | `#7F8660` | `#838A6B` |
| yellow  | `#A09360` | `#BCAE76` |
| blue    | `#929087` | `#ADAAA0` |
| magenta | `#927D8F` | `#998498` |
| cyan    | `#9D8B73` | `#B8A388` |
| white   | `#A8AFA6` | `#C3CDC0` |

| Extra     | Value     |
| --------- | --------- |
| surface   | `#181D1A` |
| overlay   | `#1D231F` |
| highlight | `#262E27` |
| border    | `#4E504C` |
| muted     | `#8A928B` |
| dim       | `#6F7B6F` |

</details>
<!-- palette:end -->

Green leads, magenta follows, and even blue is gray. [Color roles](docs/color-roles.md) shows what each color does in a port.

## 🌿 Ports

<!-- ports:start -->

Sageveil already grows in **29** places, each with a ready-to-use repository:

<table>
  <tr><td><b>Terminals</b></td><td><a href="https://github.com/sageveil/alacritty">Alacritty</a> · <a href="https://github.com/sageveil/foot">foot</a> · <a href="https://github.com/sageveil/ghostty">Ghostty</a> · <a href="https://github.com/sageveil/gnome-terminal">GNOME Terminal</a> · <a href="https://github.com/sageveil/hyper">Hyper</a> · <a href="https://github.com/sageveil/ish">iSH</a> · <a href="https://github.com/sageveil/iterm2">iTerm2</a> · <a href="https://github.com/sageveil/kitty">Kitty</a> · <a href="https://github.com/sageveil/konsole">Konsole</a> · <a href="https://github.com/sageveil/qterminal">QTerminal</a> · <a href="https://github.com/sageveil/rex">Rex</a> · <a href="https://github.com/sageveil/terminal-app">Terminal.app</a> · <a href="https://github.com/sageveil/tmux">tmux</a> · <a href="https://github.com/sageveil/wezterm">WezTerm</a> · <a href="https://github.com/sageveil/xfce-terminal">XFCE Terminal</a></td></tr>
  <tr><td><b>Editors</b></td><td><a href="https://github.com/sageveil/helix">Helix</a> · <a href="https://github.com/sageveil/nvim">Neovim</a> · <a href="https://github.com/sageveil/text-mate">TextMate</a> · <a href="https://github.com/sageveil/vscode">Visual Studio Code</a> · <a href="https://github.com/sageveil/zed">Zed</a></td></tr>
  <tr><td><b>CLI tools</b></td><td><a href="https://github.com/sageveil/fzf">fzf</a> · <a href="https://github.com/sageveil/glamour">Glamour</a> · <a href="https://github.com/sageveil/k9s">K9s</a> · <a href="https://github.com/sageveil/opencode">OpenCode</a> · <a href="https://github.com/sageveil/pi">Pi Coding Agent</a> · <a href="https://github.com/sageveil/starship">starship</a></td></tr>
  <tr><td><b>Apps</b></td><td><a href="https://github.com/sageveil/obsidian">Obsidian</a> · <a href="https://github.com/sageveil/slack">Slack</a></td></tr>
  <tr><td><b>Web</b></td><td><a href="https://github.com/sageveil/css">CSS</a></td></tr>
</table>
<!-- ports:end -->

Don't see your tool? [Grow a new one](#-create-a-new-port). 🪴

## 🏡 How it's grown

A monorepo where every theme sprouts from one palette:

- 🎨 shared color palette in `packages/palette` — the seed
- ⚙️ shared render scripts in `tools/scripts` — the soil
- 🌱 ports in `packages/ports/*` — what blooms

## 📦 Get the builds

### Prebuilt artifacts

Each port lives in its own repository, ready to clone:

`https://github.com/sageveil/<port>`

Grab the repo for your target port and you're done — no build step.

### Build from source

1. Install dependencies once:

   ```bash
   pnpm install
   ```

   Or via `just`:

   ```bash
   just init
   ```

2. Generate artifacts for a port:

   ```bash
   pnpm nx run <port>:generate
   ```

   Or via `just`:

   ```bash
   just generate <port>
   ```

3. Find rendered artifacts under:

   ```bash
   dist/ports/<port>
   ```

Note: build artifacts in `dist/ports/*` are not committed to this monorepo.
Distribution happens via dedicated port repositories.

### 🪴 Create a new port

Generate a new port package with Sageveil defaults:

```bash
pnpm nx g @sageveil/nx:port --name <port>
```

Or via `just`:

```bash
just new-port <port>
```

What the generator does:

- creates a new port under `packages/ports/<port>`
- scaffolds a flat template-only package with `templates/`
- adds `sageveil` metadata in the port `package.json`
- runs `pnpm install` after generation (unless skipped)

Templates pick palette colors by role; see [Color roles](docs/color-roles.md). Run `just readme` afterwards to list the new port in this README.

Optional metadata and template customization:

```bash
pnpm nx g @sageveil/nx:port --name <port> --displayName "<Display Name>" --description "<description>" --tags terminal --tags emulator --templateFile sageveil.eta
```

Useful flags:

- `--skipInstall` to skip running `pnpm install`
- `--skipFormat` to skip formatting generated files

Generator options:

| Option           | Type       | Default        | Description                                                                                   |
| ---------------- | ---------- | -------------- | --------------------------------------------------------------------------------------------- |
| `--name`         | `string`   | required       | Port name used for directory and package name.                                                |
| `--displayName`  | `string`   | `<port>`       | Human-readable name stored in `package.json` under `sageveil.displayName`.                    |
| `--description`  | `string`   | none           | Optional description stored in `package.json` under `sageveil.description`.                   |
| `--tags`         | `string[]` | none           | Optional `sageveil.tags` values. Pass multiple times, e.g. `--tags terminal --tags emulator`. |
| `--templateFile` | `string`   | `sageveil.eta` | Template filename created in `templates/`.                                                    |
| `--skipInstall`  | `boolean`  | `false`        | Skip the post-generation dependency install.                                                  |
| `--skipFormat`   | `boolean`  | `false`        | Skip formatting generated files.                                                              |

## 🤝 Contributing

sageveil is under active development, and contributions are welcome — new ports especially.

To contribute:

1. Open an issue describing the change, bug, or new port.
2. Make your update in the relevant package under `packages/*`.
3. Run checks before opening a PR:
   - `pnpm nx run <project>:lint` for code-bearing projects
   - `pnpm nx run <project>:typecheck`
   - `pnpm nx run <project>:test` (if applicable for non-port code packages)
4. Do not commit generated artifacts from `dist/ports/*` to this monorepo.

Available `just` recipes from the repo root:

```bash
just --list

Available recipes:
    clean port             # Clean generated artifacts for a port project.
    clean-all              # Clean generated artifacts for all port projects.
    default
    generate port          # Generate artifacts for a port project.
    generate-all           # Generate artifacts for all ports. [alias: g]
    init                   # Install workspace dependencies.
    lint project           # Run lint for a single project.
    lint-all               # Run lint for all projects.
    new-port name *args='' # Create a new port package.
    projects               # Show available Nx projects.
    readme                 # Regenerate the README badges, palette card and port list.
    screenshot             # Open the README preview layout in a new Rex tab.
    site-build             # Build the site.
    site-dev               # Start the site dev server.
    site-generate-ports    # Generate the site port manifest.
    site-preview           # Preview the site production build.
    test project           # Run tests for a single project.
    test-all               # Run all tests. [alias: t]
    typecheck project      # Run typecheck for a single project.
```

Thanks for growing the garden 🌱
