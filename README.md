# tern-break-pane

A [Tern](https://stencil.so/tern) plugin that moves the focused pane into a new
tab with **Ctrl+B !**, like `break-pane` in tmux. Programs in the pane keep
running.

## Install

```sh
tern plugin install github.com/rickythefox/tern-break-pane
```

## Use

Press Ctrl+B, then `!`. The pane becomes the last tab of its session, and Tern
shows it. A pane that is alone in its tab stays where it is.

The command is also in the command palette as **Break pane into a new tab**.

## Change the keys

The plugin always binds Ctrl+B `!`, which fits Tern's tmux shortcuts
(Settings › Keyboard › Preset › Shortcuts › tmux). If you use another prefix,
add your own keys to `keybinds` in `settings.json`:

```json
"keybinds": {
  "ctrl+a>!": "plugin.break-pane.break_pane"
}
```

Without the tmux shortcuts, this plugin makes Ctrl+B the start of a key
sequence, so programs in the terminal don't get it right away.

## Test

```sh
tern plugin test . --out /tmp/shots
```

This runs `tests/break-pane.txt` in a headless Tern and writes screenshots.

## License

MIT
