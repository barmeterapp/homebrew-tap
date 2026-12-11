# ![barmeter. See your Mac think.](docs/images/header.png)

Barmeter is a free system monitor for your Mac's menu bar. CPU, memory, GPU, network, disk,
battery and Bluetooth sit there as small bars or numbers; click any of them for the full story.
Free, private, and light enough to forget.

```sh
brew install --cask barmeterapp/tap/barmeter
```

[barmeter.app](https://barmeter.app/) · [Seven readings](#seven-readings-one-glance) ·
[Widgets](#widgets) · [Alerts](#alerts) · [History and weekly report](#history-and-weekly-report) ·
[Make it yours](#make-it-yours) · [Light enough to forget](#light-enough-to-forget) ·
[Privacy](#privacy) · [Install](#install) · [Support](#support)

![The CPU, RAM and Network cards as they open from the menu bar: CPU usage with its Live and 24 h chart, every core and the busiest processes; memory pressure with its breakdown; download and upload speeds with the local IP address](docs/images/cards.png)

## Seven readings. One glance.

Turn on the ones you care about. Each one is a bar or a number in your menu bar, and a full card
when you click it.

| Reading | In its card |
| --- | --- |
| CPU | System, user and idle, every core, the thermal state and the five busiest processes. |
| Memory | App, wired and compressed memory, memory pressure and the five busiest processes. |
| GPU | Graphics load, at a glance. |
| Network | Upload and download, and your IP address one click from the clipboard. |
| Disk | Free space, with a flash on every read and write. |
| Battery | Health, cycles, time left and watts. |
| Bluetooth | The battery of your Magic Keyboard, Mouse and Trackpad, and which headphones are connected. |

Every chart switches between **Live** and **24 h**.

## Widgets

![Barmeter widgets on the desktop: CPU, GPU and RAM, then battery, network and SSD, in small and medium sizes with live charts](docs/images/widgets.png)

CPU, RAM, GPU, SSD, Network, Battery and Bluetooth widgets, in small and medium sizes, for your
desktop and Notification Center. While Barmeter is running they update every 2 seconds, even for
items you hide from the menu bar. When it quits, they keep the last readings.

## Alerts

![Settings, Alerts: limits for CPU usage, memory and free disk space, such as above 90% for 5 minutes or below 10 GB](docs/images/alerts.png)

Get a notification when CPU, memory, free disk space or battery crosses the limit you set and stays
there for as long as you choose. The low battery alert counts only while your Mac runs on battery,
and Barmeter can also tell you when it is fully charged. Alerts are off until you turn them on.

## History and weekly report

![The weekly report window: battery, memory, temperature and storage for the week, each against the week before](docs/images/report.png)

Barmeter keeps one record per hour of CPU, memory, GPU, network, disk, battery and thermal state, for
a year or longer. Each week it puts the last one against the one before, with up to three
recommendations that say why, what to do and their source, and can notify you when the report is
ready. Per-app usage is optional and off by default.

## Command line and MCP server

The Homebrew version also installs `barmeter`, a command-line tool that reads the same history as the
weekly report and the Mac's status now. It can serve them to an AI tool, such as Claude, Cursor or
Codex, as a local MCP server. The Mac App Store version does not include it.

| Command | Prints (JSON) |
| --- | --- |
| `barmeter status` | The Mac now: CPU, memory, GPU, battery, disk and thermal state |
| `barmeter history` | One record per hour, and a summary of the range (`--hours N`, or `--from` and `--to`) |
| `barmeter apps` | CPU time and peak memory per app, if per-app history is on |
| `barmeter report` | The weekly report and its recommendations (`--week last`, `current` or a date) |
| `barmeter mcp` | Serves all of this to an AI tool over MCP (stdio); the tool starts it, you do not |

Connect your AI tool:

```sh
# Claude Code
claude mcp add --scope user barmeter -- barmeter mcp

# Codex
codex mcp add barmeter -- barmeter mcp
```

For Claude Desktop, add this to `~/Library/Application Support/Claude/claude_desktop_config.json`; for
Cursor, add it to `~/.cursor/mcp.json`. Then quit and reopen the app. Apps opened from the Dock do
not see Homebrew's folder, so this uses the full path: `/opt/homebrew/bin/barmeter` on a Mac with
Apple silicon, `/usr/local/bin/barmeter` on a Mac with an Intel chip.

```json
{
  "mcpServers": {
    "barmeter": {
      "command": "/opt/homebrew/bin/barmeter",
      "args": ["mcp"]
    }
  }
}
```

To let an AI agent do these steps for you, give it https://barmeter.app/mcp-setup.md: install or
upgrade, register the server in the client the agent runs in, verify, and undo. The agent may still
ask for your permission, depending on your settings.

The tool opens the history read-only and never changes it, makes no network connections and sends
nothing to us. What it returns goes only to the program that runs it: if you connect an AI tool, that
tool and its provider receive it, under their own terms. App names are included only if you turn on
per-app history.

## Make it yours

![Settings, CPU: show it in the menu bar, its update interval, its icon and label, the metric and the style](docs/images/settings.png)

Every item has its own settings: whether it is in the menu bar, how often it updates, its icon and
label, and its style. Pick a bar, a percentage, a line, a dial or a pie, depending on the item.
Appearance makes the menu bar text larger and bolder, and Barmeter can launch at login.

## Light enough to forget

Measured, not promised: Barmeter 1.5.2 as it installs, with its five items (CPU, memory, GPU, network
and disk) on screen and updating every 2 seconds, for five minutes on a MacBook Pro with Apple M6.

| | |
| --- | --- |
| CPU | 1.23% on average, 2.3% at the peak |
| Memory | 19 MB resting in the menu bar with its cards closed, under 45 MB after opening them |

## Privacy

Your Mac's business stays on your Mac.

- Runs in the App Sandbox with Hardened Runtime.
- No network use unless you turn on "Show public IP" or the iCloud copy of the history, or agree to
  send problem reports. All three are off by default.
- No account, no analytics, no ads.
- History and weekly reports stay on your Mac. The optional iCloud copy goes to your own private iCloud database, in encrypted fields, without per-app data.
- The command-line tool and MCP server only read the history; what they return goes only to the program you connect.
- If Barmeter quits unexpectedly or stops responding, it asks once whether to send problem reports
  automatically. Nothing is sent unless you agree.

## Install

```sh
brew install --cask barmeterapp/tap/barmeter
```

Barmeter needs macOS 14 Sonoma or later. The Homebrew build is signed with Developer ID and
notarized by Apple. The app speaks 19 languages and follows your Mac's.

| To | Run |
| --- | --- |
| Update | `brew upgrade --cask barmeter` |
| Uninstall | `brew uninstall --cask barmeter` |
| Uninstall and remove its settings, history and widget data | `brew uninstall --zap --cask barmeter` |

## Support

Write to [support@barmeter.app](mailto:support@barmeter.app).

The first time Barmeter quits unexpectedly or stops responding, it asks whether to send problem
reports automatically. With "Send Automatically", each report reaches us by itself over HTTPS: the
app and macOS versions, your Mac's model and where the app stopped, nothing else. With "Don't
Send", the report stays on your Mac until you choose "Send Problem Report…" in any of its menus or
"Send…" in Settings › Support. You can change your choice there at any time.

Barmeter is free, with no ads, tracking or in-app purchases. If it is useful to you, you can chip in
at [barmeter.app](https://barmeter.app/).

## About this repository

This is the Homebrew tap for Barmeter: it holds only the cask, `Casks/barmeter.rb`. The app's
source code is not public. For help, write to [support@barmeter.app](mailto:support@barmeter.app).
