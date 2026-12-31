# Bloodlens

A small, fast Kubernetes desktop app for macOS, written in [Blood](https://github.com/anomalyco/blood).
It covers the daily work of Freelens: browse, filter, read logs, open a shell, edit, scale, restart, delete.

## Run

You need Blood 0.0.26 and `kubectl`.

```sh
./bundle.sh && open dist/Bloodlens.app     # or: blood build --release -o bloodlens && ./bloodlens [context]
blood test
```

## Keys

| Key | Does |
|---|---|
| ⌘K | Go to any kind, namespace or action |
| ⌘[ | Back to the list of clusters (also the button at the top left) |
| ⌘N, ⌘O | Switch namespace, switch cluster |
| /, ⌘F | Filter. Every word must match |
| ↑ ↓ or j k, Enter, Esc | Move, open, close |
| o, y, l, s, e | Overview, YAML, logs, shell, edit |
| ⌘C | Copy the name, or the YAML or log on screen |
| ⌘⌫ | Delete. Confirm with ⌘Enter |

## Security

- The app never reads your credentials and makes no TLS connection of its own. `kubectl` does both.
- All reads go through one `kubectl proxy` on a private Unix socket (folder mode 0700, no TCP port).
  That proxy refuses POST, PUT, PATCH, DELETE and CONNECT.
- Every cluster starts read-only. Delete, edit, scale, restart and shell work only after you unlock,
  and the lock returns when you switch cluster or quit.
- Secret values are hidden until you ask for them, and dropped when you close the panel.
- The proxy stops when the app stops, even after a crash.

## Limits

- Not covered: Helm, metrics (CPU and memory), port forwarding, extensions, creating objects, multi-select.
- Blood is pre-alpha and its maker says not to use it in production. Try this on test clusters first.
- macOS only so far. The app is signed for the Mac that built it.

## How it works

`src/engine.blood` runs on its own thread and owns the proxy, the sockets and all JSON parsing.
`src/app.blood` holds the state, `src/view.blood` draws it, and neither does I/O.
Lists use the server's Table format, so custom resources work with no extra code.
`BLOODLENS_TRACE=1` prints launch times.
