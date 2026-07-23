# 🤖 Kurmanov AI

A local-first AI assistant for Windows, written in C#. Talks to **Ollama** running fully offline on your own machine, or to the **OpenAI** / **Google Gemini** cloud APIs when you want a bigger model — switchable at any time from a pill in the title bar. Ships as two independent apps that share no code, so you can pick whichever fits the machine in front of you.

![Kurmanov AI screenshot](KurmanovAI/screenshot1.png)

## Contents

- [Two apps, one idea](#two-apps-one-idea)
- [Features](#features)
- [Getting started](#getting-started)
- [KurmanovAI — desktop GUI](#kurmanovai--desktop-gui)
- [KurmanovAI Portable — terminal](#kurmanovai-portable--terminal)
- [Configuring providers](#configuring-providers)
- [Project structure](#project-structure)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Roadmap](#roadmap)
- [Requirements](#requirements)

---

## Two apps, one idea

| | [`KurmanovAI/`](KurmanovAI) | [`KurmanovAIPortable/`](KurmanovAIPortable) |
|---|---|---|
| What it is | Full desktop GUI (WinForms) | Single-file terminal app (`kurmanov.exe`) |
| Best for | Daily use, multiple ongoing chats | Weak/low-spec PCs, scripting, remote/SSH sessions |
| UI | Custom dark window, sidebar, streaming bubbles | Plain colored terminal REPL |
| Code | Owns all its UI code | **Independent copies** of the provider/settings code — no shared project reference, no shared dependency |
| Settings | `%AppData%\KurmanovAI\settings.json` | `%AppData%\KurmanovAIPortable\settings.json` (separate file, separate defaults) |

They were built from the same design, but deliberately don't share a build-time dependency — you can copy just the `KurmanovAIPortable` folder to a machine that will never run the GUI, and it works standalone.

---

## Features

### Multi-provider chat
Every request goes through a common `IChatProvider` interface (`ChatProvider.cs`), so the app doesn't care whether it's talking to a local server or a cloud API:
- **Ollama** — fully local, no API key, works offline. Needs `ollama serve` running.
- **OpenAI** — any `gpt-*`/`o1`/`o3`/`o4` chat model your key has access to.
- **Google Gemini** — via the Generative Language API.
- *(Planned: Qwen, Anthropic Claude — see [Roadmap](#roadmap).)*

Switch providers from the pill next to the model selector; each provider remembers its own last-used model independently.

### Chats & folders (GUI)
A sidebar like Claude Projects/ChatGPT: create as many chats as you want, organize them into collapsible folders, rename or delete either, drag context between them via right-click → "Move to folder". Every chat is saved independently to `workspace.json` and reloaded exactly as you left it, including scroll position on next launch.

### Streaming, editing, regenerating
Responses stream token-by-token with a **Stop** button that actually cancels the in-flight request. Right-click any of your own messages to edit-and-resend (drops everything after it and replays); right-click an assistant reply to regenerate it from the same prompt. Start typing `/` and a command palette pops up with autocomplete.

### WordPress integration
Configured once with a site URL, username, and an [Application Password](https://make.wordpress.org/core/2020/11/05/application-passwords-integration-guide/) (Settings → WordPress, or the Plugins window to toggle it on/off):
- `/wp-publish` — the last assistant reply becomes a **draft** post on your site.
- `/wp-import <id|url>` — pulls an existing post or page's content into the conversation as context, so you can ask the model to edit, summarize, or extend it.

### Plugins window
A small popup off the icon rail listing integrations (WordPress today) with an on/off toggle and a shortcut straight into that integration's Settings tab. New integrations get their own card here as they're added.

### Everything else
- 📎 Drag-and-drop a text/code file straight into the chat to attach its contents.
- ⚙️ Settings tabs for generation params (temperature, max tokens, system prompt), API keys, and WordPress credentials.
- 🖼️ A Claude/ChatGPT-style empty-chat screen with one-click command shortcuts instead of a blank void.
- 🌓 Custom-drawn dark UI throughout — borderless window with its own drag/resize/snap handling, overlay scrollbars, no native Windows chrome.

---

## Getting started

1. **Install the [.NET 10 SDK](https://dotnet.microsoft.com/download)** (or just the runtime if you're only running a prebuilt exe).
2. **(Optional, for local models) Install [Ollama](https://ollama.com/download)** and pull a model that fits your GPU/VRAM, e.g.:
   ```cmd
   ollama pull phi3.5
   ```
   `phi3.5` is the app's default — small enough for a 4–6GB card. Swap in something bigger (`qwen2.5:14b`, etc.) if you have the VRAM.
3. **Clone the repo and pick an app:**
   ```cmd
   git clone https://github.com/NoBugNotNub/KurmanovAI.git
   cd KurmanovAI
   ```
   Then jump to whichever section below matches what you want to run.

---

## KurmanovAI — desktop GUI

### Commands
| Command | Description |
|---|---|
| `/help` | Show help |
| `/start` | Start Ollama |
| `/status` | Show system status |
| `/model` | Select model (searchable list) |
| `/clear` | Clear the current chat |
| `/wp-publish` | Publish the last reply to WordPress as a draft |
| `/wp-import <id\|url>` | Import a WordPress post/page into the conversation |
| `/exit` | Exit the program |
| `!command` | Run a shell command, e.g. `!dir` |

### Keyboard & mouse
| Action | Result |
|---|---|
| `Enter` | Send message |
| `Shift+Enter` | New line without sending |
| `↑` / `↓` in the `/` palette | Move selection |
| Right-click a message | Copy / edit / regenerate |
| Drag a file onto the chat | Attach its contents |

### Build & run
```cmd
cd KurmanovAI
dotnet publish -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -o ./publish
publish\KurmanovAI.exe
```

### Installer
If you have (or build) `installer/KurmanovAI_Setup.exe`, run it for a Start Menu entry, desktop shortcut, and uninstaller. To rebuild it yourself (requires [Inno Setup](https://jrsoftware.org/isinfo.php)):
```cmd
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer.iss
```

---

## KurmanovAI Portable — terminal

A lightweight, standalone console REPL — no WinForms, no dependency on the GUI project, its own settings file. Built for machines too weak to comfortably run the desktop app, or for scripting/remote sessions where a terminal is all you've got.

### Commands
Same idea as the GUI, plus `/provider` (there's no dropdown in a terminal, so switching providers is its own command):

| Command | Description |
|---|---|
| `/help` | Show help |
| `/start` | Start Ollama (only for the local provider) |
| `/status` | Show connection status |
| `/model` | Pick a model from a numbered list |
| `/provider` | Switch between Ollama / OpenAI / Google |
| `/clear` | Clear the session's context |
| `/wp-publish` | Publish the last reply to WordPress as a draft |
| `/wp-import <id\|url>` | Import a WordPress post/page into the context |
| `/exit` | Exit |
| `!command` | Run a shell command |

`Ctrl+C` cancels an in-flight generation instead of killing the process.

### Build & install

The portable app is pure console C# with no Windows-only APIs, so it builds and runs on Windows, Linux, and macOS alike — only the install script differs per OS. All three do the same thing: publish a single-file `kurmanov` binary and add its folder to your PATH.

```cmd
cd KurmanovAIPortable
dotnet build
dotnet run
```

**Windows** (PowerShell):
```powershell
cd KurmanovAIPortable
.\install.ps1
```
Publishes `kurmanov.exe` to `%LocalAppData%\KurmanovAIPortable\` and adds that folder to your **user** PATH.

**Linux** (bash):
```bash
cd KurmanovAIPortable
chmod +x install-linux.sh
./install-linux.sh
```
Publishes `kurmanov` (auto-detects `linux-x64` vs `linux-arm64`) to `~/.local/share/kurmanov/` and appends a PATH line to `~/.bashrc` or `~/.zshrc` (whichever matches `$SHELL`).

**macOS** (bash/zsh):
```bash
cd KurmanovAIPortable
chmod +x install-macos.sh
./install-macos.sh
```
Publishes `kurmanov` (auto-detects `osx-arm64` for Apple Silicon vs `osx-x64` for Intel) to `~/.local/share/kurmanov/`, clears the Gatekeeper quarantine flag, and appends a PATH line to `~/.zshrc` or `~/.bash_profile`.

None of these scripts run automatically — they edit a persistent environment variable / shell profile, so run the one for your OS yourself when you're ready. **Open a new terminal window afterward** (PATH/profile changes don't apply to already-open shells) and run `kurmanov`.

### Truly portable use
Because it has no shared dependency on the GUI project, you can also just copy the published binary (`kurmanov.exe` / `kurmanov`, from `bin/.../<rid>/` or wherever the install script put it) onto a USB stick or another machine of the same OS and run it directly — it'll create its own settings file (`%AppData%\KurmanovAIPortable\settings.json` on Windows, `~/.config/KurmanovAIPortable/settings.json` on Linux/macOS) on first launch there, no installation needed beyond having the .NET 10 runtime present.

---

## Configuring providers

Both apps store settings as JSON in their own `%AppData%` folder (see the [table above](#two-apps-one-idea)):

| Provider | What you need | Where to get it |
|---|---|---|
| **Ollama** | Nothing — just `ollama serve` running locally | [ollama.com](https://ollama.com) |
| **OpenAI** | API key | platform.openai.com → API keys |
| **Google Gemini** | API key | aistudio.google.com → Get API key |
| **WordPress** | Site URL, username, Application Password | Your site → Users → Profile → Application Passwords |

In the GUI, all of this lives under **Settings** (⚙ on the icon rail) → **API** / **WordPress** tabs, or **Plugins** (🧩) for turning WordPress on/off. In the CLI, use `/provider` and `/model` to pick a provider/model; API keys and WordPress credentials currently need to be set either from the GUI (if both share a machine — they don't share a settings file, so this only helps as a template) or by editing `%AppData%\KurmanovAIPortable\settings.json` directly.

---

## Project structure

```
KurmanovAI/                  Desktop GUI (WinForms)
├── MainForm.cs               Window chrome, sidebar wiring, chat logic
├── ChatProvider.cs           IChatProvider interface + ChatTurn
├── OllamaClient.cs           Local provider
├── OpenAiClient.cs           Cloud provider
├── GoogleAiClient.cs         Cloud provider
├── WordPressClient.cs        REST API client (Application Passwords)
├── Settings.cs / Workspace.cs  Persisted settings / chats+folders
└── UI/                       Custom-drawn controls (bubbles, sidebar, popups...)

KurmanovAIPortable/            Terminal app — independent copies of the
├── Program.cs                 non-WinForms files above, own namespace,
├── ChatProvider.cs             own Settings storage, no shared project
├── OllamaClient.cs             reference to KurmanovAI/.
├── ...
├── install.ps1                Windows: publish + add to user PATH
├── install-linux.sh           Linux: publish + add to PATH via ~/.bashrc or ~/.zshrc
└── install-macos.sh           macOS: publish + add to PATH via ~/.zshrc or ~/.bash_profile
```

---

## Troubleshooting

**"Ollama не запущен" / status shows offline** — run `ollama serve`, or click ▶ "Запустить" (GUI) / `/start` (CLI). Cloud providers don't need this.

**Model dropdown/`/model` shows nothing** — you haven't pulled any models for that provider (Ollama: `ollama pull <name>`), or the configured API key is missing/invalid for OpenAI/Google.

**"HTTP Error: NotFound" from Ollama** — the model set in Settings isn't pulled on this machine. `ollama pull phi3.5` (or whatever model is configured) fixes it.

**`kurmanov` not found after running `install.ps1`** — PATH changes only apply to *new* terminal windows; close and reopen your terminal.

**WordPress publish/import fails** — double-check the site URL includes no trailing slash issues (either form works, it's normalized), that the Application Password was copied exactly as generated (spaces included), and that the plugin is enabled in the Plugins window.

---

## FAQ

**Do the GUI and CLI share chat history?** No — separate settings files, and the CLI's conversation lives only in memory for that session. They share nothing at runtime by design (see [Two apps, one idea](#two-apps-one-idea)).

**Is my data sent anywhere?** Only if you choose a cloud provider (OpenAI/Google) or use the WordPress integration — both are opt-in. The Ollama provider never leaves your machine.

**Can I use a model that isn't in the picker?** For Ollama, pull it (`ollama pull <name>`) and it'll show up. For OpenAI/Google, the picker lists what your API key can access; models too new for this app to know about should still appear since the list comes from the provider's own API, not a hardcoded set.

---

## Roadmap

- Qwen and Anthropic Claude as additional providers
- More Plugins-window integrations beyond WordPress
- Chat history sync between the GUI and Portable apps (currently intentionally separate)

---

## Requirements

| Component | Version |
|---|---|
| **.NET SDK** (to build) / **.NET Runtime** (to run) | 10.0+ |
| **Ollama** | 0.1.0+ (only needed if you use the local provider) |
| **KurmanovAI (GUI)** | Windows 10/11 only — built on WinForms |
| **KurmanovAI Portable (CLI)** | Windows, Linux, or macOS — see [install scripts](#kurmanovai-portable--terminal) |
