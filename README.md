# Bloodlens

A small, fast Kubernetes desktop app for macOS, written in [Blood](https://github.com/anomalyco/blood).
It covers the daily work of Lens and Freelens.

## Run

You need Blood 0.0.26 and `kubectl`. The Helm pages also need `helm` (3 or 4).

```sh
./bundle.sh && open dist/Bloodlens.app     # or: blood build --release -o bloodlens && ./bloodlens [context]
blood test
```

## Clusters

The first page lists every cluster in your kubeconfig. Click one to connect. If it can't be reached,
you stay on this page and see why.

- **Add kubeconfig** adds more files. Two files may use the same context name.
- **Find in cloud** looks for clusters in AWS, Azure and Google Cloud with the sign-ins that `aws`, `az`
  and `gcloud` already have. For AWS it looks in each profile's own region.
- The strip on the left holds pinned clusters. A cluster is pinned the first time it connects.
- **All clusters** at the top left takes you back. The connection stays open until you disconnect.

Only add kubeconfig files you trust: a kubeconfig can name a program that `kubectl` runs to sign in.

## What it does

| Area | Features |
|---|---|
| Lists | Every kind the cluster has, custom resources too. Live updates, filter, sort, tick several rows and act on them at once |
| Overview | CPU, memory, network, health of all workloads, recent warnings |
| Details | Charts, containers, probes, conditions, events, certificates, and links to every related object |
| Logs | All pods of a workload in one view, by time. Pick a container, find, show times, see the run before a crash, save to a file |
| Terminals | Tabs for your own shell on this cluster, a pod, a debug container or a node |
| Changes | Create from a template, edit YAML with colors and undo, see what you changed and revert it, delete, scale, restart, roll back |
| Jobs and nodes | Run a CronJob now, suspend, resume, cordon, drain |
| Port forwards | Open a port of a pod or service on this Mac. It reconnects by itself after a rollout |
| Helm | Releases, history, values and manifest. Install, upgrade, roll back, uninstall, add chart repositories |
| GitOps | Argo CD (sync, refresh), Argo Rollouts (promote, abort), Flux (sync, suspend, resume) |
| Add-ons | KEDA and Karpenter under Autoscaling. External Secrets with sync |
| Security | What the Trivy Operator found: vulnerabilities, risky settings and secrets in images, the worst first. Save every finding as CSV |
| Windows | Two tabs side by side, and more windows. Each window has its own lock on changes |
| Favorites | Right-click a kind in the sidebar to keep it at the top |
| Sizes | Drag the edge of the sidebar, the details panel, the tabs below or a column. Double-click an edge for its usual size. The app remembers them |

CPU and memory in tables come from metrics-server. Charts of the past hour come from Prometheus, which
the app finds by its usual service names. Without Prometheus, charts start when you connect.

## Keys

| Key | Does |
|---|---|
| ⌘K | Go to any kind, namespace or action |
| ⌘[ | Go to all clusters, and back |
| ⌘O | On the clusters page: add kubeconfig files |
| ⌘L | On the clusters page: find clusters in the cloud |
| ⌘N, ⌘O | In a cluster: switch namespace, switch cluster |
| Right-click a row | Everything you can do to it |
| /, ⌘F | Filter. Every word must match |
| Space, Shift with ↑ ↓, ⌘A | Mark rows, to act on several at once |
| ⌘T, ⌘J, ⌘W | New terminal, fold the tabs below, close a tab (or the window when no tab is open) |
| ⌘D | Show two tabs side by side |
| ⇧⌘N | New window |
| ⌘S | Save what the editor holds |
| ↑ ↓ or j k, Enter, Esc | Move, open, close |
| o, y, l, s, e | Overview, YAML, logs, shell, edit |
| ⌘C | Copy the name, or the YAML or log on screen |
| ⌘⌫ | Delete. Confirm with ⌘Enter |

## Security

- The app never reads your credentials and makes no TLS connection of its own. `kubectl` does both.
- All reads go through one `kubectl proxy` on a private Unix socket (folder mode 0700, no TCP port).
  That proxy refuses POST, PUT, PATCH, DELETE and CONNECT.
- Every cluster starts read-only. Every change, terminal and port forward needs you to unlock first.
  Locking again closes terminals and port forwards. The lock returns when you switch cluster or quit.
- Changes run as single `kubectl` or `helm` commands, with your own cluster permissions.
- Port forwards listen on 127.0.0.1 only, and end with the app.
- A terminal for the cluster is your own shell. It can do anything you can do in Terminal.app.
- Secret values are hidden until you ask for them, and dropped when you close the panel.
- The app remembers file paths, pinned names and sizes in `~/Library/Application Support/Bloodlens/settings.tsv`.
  It never changes your kubeconfig.
- **Find in cloud** only reads from the cloud. It writes what it finds to `clouds` in that same folder, which only
  you can read. Files for Azure may hold a sign-in, so delete them there when you no longer need them.
- The app sends nothing to its maker: no account, no usage data, no update check.
- The proxy stops when the app stops, even after a crash.

## Limits

- Not covered: extensions, AI chat, cost figures, team accounts, a light theme.
- Argo CD, Flux, KEDA and External Secrets were tested with sample objects, without the real controllers.
  Argo Rollouts and Karpenter are untested.
- **Find in cloud** was tested with the real `aws` tool against a stand-in server. `az` and `gcloud` are untested.
- The Values tab and a release's own values show as Helm keeps them. Don't put passwords in Helm values.
- Blood is pre-alpha and its maker says not to use it in production. Try this on test clusters first.
- macOS only so far. The app is signed for the Mac that built it.

## How it works

`src/engine.blood` runs on its own thread and owns the proxy, the sockets and all JSON parsing.
`src/app.blood` holds the state, `src/view.blood` draws it, and neither does I/O.
Lists use the server's Table format, so custom resources work with no extra code.
`BLOODLENS_TRACE=1` prints launch times.
