<p align="center">
    <img src="https://raw.githubusercontent.com/sageveil/sageveil/refs/heads/main/assets/sageveil-logo.png" width="80" />
    <h2 align="center">@sageveil/rex</h2>
</p>

<p align="center">A minimalist low-contrast, green-tinted colorscheme 🌱</p>

# @sageveil/rex

## Overview

The sageveil Rex port provides a calm terminal palette that matches the rest of the ecosystem.

## Get the theme

### Prebuilt releases

Download the theme from the dedicated repository: <https://github.com/sageveil/rex>.

### Build from the monorepo

1. Install dependencies once: `pnpm install`
2. Render the theme: `pnpm nx run rex:generate`
3. The files land in `dist/ports/rex/`

## Generated files

- `sageveil` – theme file in Ghostty's format, which Rex imports

## Apply sageveil

1. In Rex, open **Settings → Themes**, choose **Import Theme**, and select the `sageveil` file. Rex adds it to your custom themes.
2. Choose **sageveil** as the **Dark Mode** theme in **Settings → Themes**.

## Development

[sageveil/sageveil](https://github.com/sageveil/sageveil) is the main project monorepo. All development happens there.

[sageveil/rex](https://github.com/sageveil/rex) is used only for easy distribution of the ready-to-use Rex colorscheme.
