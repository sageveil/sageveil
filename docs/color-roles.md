# Color roles

Port templates pick palette tokens by role, so a keyword, a link or an active tab has the same color in every port. Tokens are template context paths: `ansi.base.green` is `it.ansi.base.green`.

`ansi.base.blue` and `ansi.bright.blue` fill a terminal's ANSI blue slot and color slots named blue, such as VS Code's `charts.blue`. No role uses them.

## Accents

| Role                                                                                              | Token                                        |
| ------------------------------------------------------------------------------------------------- | -------------------------------------------- |
| Primary accent: focused borders, active tabs and windows, buttons, prompts, pointers, directories | `ansi.base.green`                            |
| Titles, fuzzy-match characters                                                                    | `ansi.bright.green`                          |
| Secondary accent: git branches, hosts, badges, marks, key hints                                   | `ansi.base.magenta`                          |
| Search matches                                                                                    | `ansi.base.magenta` or `ansi.bright.magenta` |

## Text and surfaces

| Role                                               | Token                                      |
| -------------------------------------------------- | ------------------------------------------ |
| Background                                         | `ansi.base.black`                          |
| Panels, status lines, sidebars                     | `extras.surface`                           |
| Popups, floating windows                           | `extras.overlay`                           |
| Selection, selected list items                     | `extras.highlight`                         |
| Borders                                            | `extras.border`                            |
| Text                                               | `ansi.base.white`                          |
| Emphasized text                                    | `ansi.bright.white`                        |
| Secondary text                                     | `extras.muted`                             |
| Faint text: comments, line numbers, inactive items | `extras.dim`, which is `ansi.bright.black` |
| Cursor                                             | `extras.cursor` on `extras.cursor_text`    |

## Syntax

| Role                                                          | Token                               |
| ------------------------------------------------------------- | ----------------------------------- |
| Comments                                                      | `extras.dim`, italic                |
| Keywords, storage, imports, preprocessor directives, labels   | `ansi.base.magenta`                 |
| Functions, methods, macros                                    | `ansi.base.green`                   |
| Types, classes, namespaces, constructors                      | `extras.muted`                      |
| Strings, characters                                           | `ansi.base.yellow`                  |
| Escapes, regular expressions, symbols, attributes, decorators | `ansi.bright.magenta`               |
| Numbers, booleans, constants, enum members                    | `ansi.base.cyan`                    |
| Built-in variables such as `this` and `self`                  | `ansi.base.magenta`, italic         |
| Variables, parameters, properties                             | `ansi.base.white`                   |
| Operators, punctuation                                        | `ansi.base.white` or `extras.muted` |
| Markup tags                                                   | `ansi.bright.green`                 |
| Exceptions, invalid code                                      | `ansi.base.red`                     |

## Markup

| Role                                    | Token                    |
| --------------------------------------- | ------------------------ |
| Heading 1                               | `ansi.bright.green`      |
| Heading 2                               | `ansi.base.yellow`       |
| Heading 3                               | `ansi.base.green`        |
| Heading 4                               | `ansi.base.cyan`         |
| Heading 5                               | `ansi.base.white`        |
| Heading 6                               | `extras.muted`           |
| Headings in apps with one heading color | `ansi.bright.yellow`     |
| Link text, list markers                 | `ansi.base.green`        |
| URLs                                    | `extras.dim`, underlined |
| Inline code                             | `ansi.bright.green`      |
| Code blocks                             | `ansi.base.white`        |
| Bold, italic                            | Style only, no color     |
| Quotes                                  | `extras.muted`, italic   |
| Horizontal rules                        | `extras.border`          |

## Status

| Role               | Token               |
| ------------------ | ------------------- |
| Errors, deleted    | `ansi.base.red`     |
| Warnings, modified | `ansi.base.yellow`  |
| Info, renamed      | `ansi.base.cyan`    |
| Hints, conflicts   | `ansi.base.magenta` |
| Success, added     | `ansi.base.green`   |
| Ignored            | `extras.dim`        |

## Editor modes

| Mode           | Token                |
| -------------- | -------------------- |
| Normal         | `ansi.base.green`    |
| Insert         | `ansi.bright.yellow` |
| Visual, select | `ansi.base.magenta`  |
| Replace        | `ansi.base.yellow`   |
| Command        | `ansi.base.red`      |
