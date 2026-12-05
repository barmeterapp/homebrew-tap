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

## Make it yours

![Settings, CPU: show it in the menu bar, its update interval, its icon and label, the metric and the style](docs/images/settings.png)

Every item has its own settings: whether it is in the menu bar, how often it updates, its icon and
label, and its style. Pick a bar, a percentage, a line, a dial or a pie, depending on the item.
Appearance makes the menu bar text larger and bolder, and Barmeter can launch at login.

## Light enough to forget

Measured, not promised: a Release build with five items in the menu bar (CPU, memory and GPU every
second, network and disk every 2 seconds), for five minutes on a MacBook Pro with Apple M6.

| | |
| --- | --- |
| CPU | 0.79% on average, 1.7% at the peak |
| Memory | 21 MB resting in the menu bar with its cards closed, under 45 MB after opening them |

## Privacy

Your Mac's business stays on your Mac.

- Runs in the App Sandbox with Hardened Runtime.
- No network use unless you turn on "Show public IP", which is off by default.
- No account, no analytics, no ads.
- History and weekly reports stay on your Mac and are never uploaded.
- If Barmeter quits unexpectedly or stops responding, macOS's report about it stays on your Mac.
  Nothing is sent unless you choose to send it.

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

If Barmeter quit unexpectedly or stopped responding, choose "Send Problem Report…" in any of its
menus, or in Settings › Support. It opens an email to us in your own mail app with the report
attached: the app and macOS versions, your Mac's model and where the app stopped. You can read it
first; nothing is sent until you send the email.

Barmeter is free, with no ads, tracking or in-app purchases. If it is useful to you, you can chip in
at [barmeter.app](https://barmeter.app/).

## About this repository

This is the Homebrew tap for Barmeter: it holds only the cask, `Casks/barmeter.rb`. The app's
source code is not public. For help, write to [support@barmeter.app](mailto:support@barmeter.app).
