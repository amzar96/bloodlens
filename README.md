<p align="center"><img src="icon.svg" width="160" alt="Bloodlens logo: a drop of blood that holds a camera lens"></p>

<h1 align="center">Bloodlens</h1>

<p align="center">A small, fast Kubernetes desktop app for macOS, written in <a href="https://github.com/anomalyco/blood">Blood</a>.</p>

Bloodlens does the daily work of Lens and Freelens.
Blood is pre-alpha, and its maker says not to use it in production. Use test clusters first.

<p align="center"><b><a href="https://github.com/laksamanakeris/bloodlens/releases/latest">Download for macOS</a></b> (Apple silicon, macOS 15 or later)</p>

![The overview of a cluster: CPU, memory, the health of all workloads, and recent warnings](docs/overview.png)

## Why try Bloodlens

- **It starts fast.** The first frame shows in 0.21 to 0.33 seconds on an Apple M4 Pro. The first start after a build took 0.72 seconds.
- **It is small.** The app uses 5 MB on disk. It does not contain a web browser.
- **It is safe by default.** Each cluster starts read-only. You must unlock a cluster before you can change it.
- **It has no paid plan.** Security reports, GitOps, split tabs and cloud search are in the app. In Lens, these need a paid plan.
- **It is private.** There is no account, no usage data and no update check.
- **It works with large lists.** We deleted 5,000 pods at once in a test. The app dropped no frames in the traces that we read.

Use Freelens or Lens if you need Windows, Linux, extensions, or a mature product.

## Comparison

We checked this table on 1 January 2027.

| | Bloodlens | Freelens 2.2.0 | Lens |
|---|---|---|---|
| Price | No paid plan | Free | Free Personal plan with limits [1]. Plus costs $25 a month, paid yearly |
| Source code | Public, MIT | Public, MIT | Not checked |
| Systems | macOS | macOS, Windows, Linux | macOS, Windows, Linux |
| Built with | Blood, native window | TypeScript, Electron | Not checked |
| Size | 5 MB app, 3 MB as a zip | 205 MB download (macOS arm64) | Not checked |
| Account | Not necessary | Not necessary | Necessary to activate |
| `kubectl` and `helm` | You install them | In the app | Not checked |
| Helm releases and charts | Yes | Yes | Yes |
| Pinned clusters (hotbar) | Yes | Yes | Paid plan |
| Show and revert YAML edits | Yes | Not found | Paid plan |
| Split tabs and more windows | Yes | Not found | Paid plan |
| Vulnerability reports (Trivy Operator) | Yes | Not found | Paid plan |
| Flux | Yes | Extension | Paid plan |
| Argo CD | Yes | Not found | Paid plan |
| External Secrets | Yes | Extension | Paid plan |
| KEDA and Karpenter | Yes | Extension | Paid plan (Autoscaling) |
| Find clusters in AWS, Azure, Google Cloud | Yes | Not found | Paid plan |
| Extensions | No | Yes | Paid plan |
| AI chat | No | Extension | Paid plan |
| Cost figures | No | Not found | Paid plan |

[1] An organization with more than $10 million in yearly revenue or funding must buy a plan.

- "Not found" means that we searched the Freelens 2.2.0 source code and its official extensions. Other extensions can add these features.
- We did not measure the start time of Freelens or Lens.
- Some Bloodlens features have had few tests. Read [Limits](#limits).

Sources: [Freelens 2.2.0](https://github.com/freelensapp/freelens/releases/tag/v2.2.0),
[Freelens repositories](https://github.com/orgs/freelensapp/repositories),
[Lens prices](https://lenshq.io/pricing),
[Lens activation](https://docs.lenshq.io/k8slens/getting-started/activate-lens-desktop/),
[Lens systems](https://docs.lenshq.io/k8slens/getting-started/install-lens/).

## Screenshots

All pictures show a test cluster.

**Security reports.** The worst image is first. The panel shows each vulnerability.

![A list of vulnerability reports, with the findings of one image in the side panel](docs/security.png)

**Logs.** All pods of one workload are in one view.

![A deployment, with the logs of its two pods in one tab](docs/logs.png)

**Split tabs.** A YAML editor is next to a terminal. The orange bar shows that changes are unlocked.

![A YAML editor on the left, and a terminal on the right](docs/split.png)

**Pod details.** Each related object is a link.

![A pod with its charts, its security reports and its related objects](docs/pods.png)

## Install

You need these:

- A Mac with Apple silicon and macOS 15 or later
- `kubectl`: run `brew install kubectl`
- `helm` 3 or 4, for the Helm pages only: run `brew install helm`

Then do these steps:

1. Download `Bloodlens-macos-arm64.zip` from the [latest release](https://github.com/laksamanakeris/bloodlens/releases/latest).
2. Open the zip, and move `Bloodlens` to the `Applications` folder.
3. Open `Bloodlens`. macOS blocks it, because the app has no Apple Developer signature yet.
4. Open **System Settings**, then **Privacy & Security**. Click **Open Anyway** next to the message about Bloodlens.

macOS asks for this one time for each version.
Each release shows the SHA-256 of its zip. To compare it, run `shasum -a 256 Bloodlens-macos-arm64.zip`.

## Build it yourself

You need Blood 0.0.26. macOS does not block an app that you build.

```sh
git clone https://github.com/laksamanakeris/bloodlens && cd bloodlens
./bundle.sh && open dist/Bloodlens.app
```

Run the tests:

```sh
blood test
```

## Clusters

The first page shows each cluster in your kubeconfig. Click a cluster to connect.
If the connection fails, the app stays on this page and shows the cause.

- **Add kubeconfig** adds more files. Two files can use the same context name.
- **Find in cloud** finds clusters in AWS, Azure and Google Cloud. It uses your `aws`, `az` and `gcloud` sign-ins.
  For AWS, it looks only in the region of each profile.
- The strip on the left holds pinned clusters. The app pins a cluster when it connects for the first time.
- **All clusters** at the top left goes back to this page. The connection stays open until you disconnect.

**Warning:** Add only kubeconfig files that you trust. A kubeconfig can name a program, and `kubectl` runs that program to sign in.

## Features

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

- CPU and memory in tables come from metrics-server.
- Charts of the past hour come from Prometheus. The app finds Prometheus by its usual service names.
- Without Prometheus, charts start when you connect.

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

- The app does not read the credentials in your kubeconfig. It makes no TLS connection. `kubectl` does both.
- All reads go through one `kubectl proxy` on a private Unix socket. The folder mode is 0700, and there is no TCP port.
- That proxy refuses POST, PUT, PATCH, DELETE and CONNECT.
- Each cluster starts read-only. You must unlock it before a change, a terminal or a port forward.
- When you lock a cluster, its terminals and port forwards close. The lock returns when you switch cluster or quit.
- Each change is one `kubectl` or `helm` command. It uses your own cluster permissions.
- Port forwards listen on 127.0.0.1 only. They end when the app ends.
- A cluster terminal is your own shell. It can do all that you can do in Terminal.app.
- The app hides secret values until you ask for them. It drops them when you close the panel.
- The app keeps file paths, pinned names and sizes in `~/Library/Application Support/Bloodlens/settings.tsv`.
  It does not change your kubeconfig.
- **Find in cloud** only reads from the cloud. It writes the results to `clouds` in the same folder. Only you can read them.
- **Caution:** Cloud files for Azure can hold a sign-in. Delete them when you do not need them.
- The proxy stops when the app stops, also after a crash.

## Limits

- These features are not in the app: extensions, AI chat, cost figures, team accounts, a light theme.
- We tested Argo CD, Flux, KEDA and External Secrets with sample objects only. We did not use the real controllers.
- We did not test Argo Rollouts and Karpenter.
- We tested **Find in cloud** with the real `aws` tool and a fake server. We did not test the real `az` and `gcloud`.
- The **Values** tab shows Helm values as Helm keeps them. Do not put passwords in Helm values.
- The app runs on macOS 15 or later, on Apple silicon only. We tested it on one Mac.
- The app has no Apple Developer signature. macOS blocks a downloaded copy until you allow it.

## How it works

- `src/engine.blood` runs on its own thread. It owns the proxy, the sockets and the JSON parser.
- `src/app.blood` holds the state. `src/view.blood` draws the state. Neither file does I/O.
- Lists use the Table format of the server. Thus, custom resources need no extra code.
- `BLOODLENS_TRACE=1` prints the start times.

## License

[MIT](LICENSE)
