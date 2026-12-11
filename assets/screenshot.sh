#!/bin/sh
# Builds the layout for assets/sageveil-preview.png in a new Rex tab: pi on the
# left, Neovim on the sample at the top right, and a shell running the port
# build at the bottom right. Run it from a Rex terminal at the repo root:
#
#   sh assets/screenshot.sh [SESSION]
#
# SESSION defaults to the session of the terminal you run it from.
set -eu

repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
sample=assets/screenshot-sample.ts
# The backticks are Markdown for pi, not command substitution.
# shellcheck disable=SC2016
prompt='In assets/screenshot-sample.ts, make GET /posts return the newest posts first by updatedAt and cap limit at 50. Keep the diff minimal, run `pnpm exec oxfmt --check assets/screenshot-sample.ts`, and leave requireAuth for later. Reply in two sentences.'

# The pi pane runs this script again with "pi" to start the session.
if [ "${1:-}" = pi ]; then
  # quietStartup hides the list of skills and extensions, and pi reads it only
  # from settings, so pi runs with a copy of the agent directory that sets it.
  agent_dir=${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}
  shot_dir=${TMPDIR:-/tmp}/sageveil-screenshot-pi
  rm -rf "$shot_dir"
  mkdir -p "$shot_dir"
  for entry in "$agent_dir"/*; do ln -s "$entry" "$shot_dir/"; done
  rm "$shot_dir/settings.json"
  jq '. + {quietStartup: "header"}' "$agent_dir/settings.json" >"$shot_dir/settings.json"
  exec pi --agent-dir "$shot_dir" --no-session --no-skills --no-mcp \
    --tools read,edit,bash "$prompt"
fi

# A pane ID also selects the session that holds it.
session=${1:-${REX_BLOCK:-}}
if [ -z "$session" ]; then
  echo 'Run this from a Rex terminal, or pass a session.' >&2
  exit 1
fi
if ! git -C "$repo" diff --quiet HEAD -- "$sample"; then
  echo "$sample has local changes. Restore it first: git checkout -- $sample" >&2
  exit 1
fi

first_block() { jq -er '.block_ids[0]'; }

left=$(rex window new -s "$session" -c "$repo" --json | first_block)
# Neovim checks the file every second, so it shows pi's edit without a focus
# change, and clears the "File reloaded" message that follows.
top=$(rex split -s "$session" -b "$left" --split=right -c "$repo" --focus=false --json -- \
  nvim +36 -c 'set norelativenumber' -c 'normal! zz' \
  -c "lua vim.fn.timer_start(1000, function() vim.cmd('silent! checktime') end, { ['repeat'] = -1 }) vim.api.nvim_create_autocmd('FileChangedShellPost', { callback = function() vim.defer_fn(function() vim.cmd('echo') end, 100) end })" \
  "$sample" | first_block)
bottom=$(rex split -s "$session" -b "$top" --split=below -c "$repo" --env NX_TUI=false \
  --focus=false --json | first_block)

rex send -s "$session" -b "$bottom" 'pnpm nx run-many -t generate --skip-nx-cache'
rex send-key -s "$session" -b "$bottom" enter

# pi loads its theme and statusline from dist/ports/pi, so it starts after the
# build has rewritten them.
tries=0
until rex capture -s "$session" -b "$bottom" --trim | grep -q 'Successfully ran target generate'; do
  tries=$((tries + 1))
  if [ "$tries" -ge 180 ]; then
    echo 'The port build did not finish within 3 minutes.' >&2
    exit 1
  fi
  sleep 1
done
rex send -s "$session" -b "$left" 'sh assets/screenshot.sh pi'
rex send-key -s "$session" -b "$left" enter
rex focus -s "$session" "$left"

cat <<EOF
The layout is ready. Once pi has replied:
1. Capture the Rex window with Cmd+Shift+4, then Space, and save it as
   assets/sageveil-preview.png.
2. Compress it without losing quality:
   nix shell nixpkgs#oxipng -c oxipng -o 4 --strip safe assets/sageveil-preview.png
3. Undo pi's edit: git checkout -- $sample
EOF
