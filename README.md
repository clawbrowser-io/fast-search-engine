# Fast Search Engine

A multi-channel web search skill for AI agents, powered by [ClawBrowser](https://github.com/clawbrowser-io/clawbrowser) headless browser with full JavaScript execution.

## Overview

Fast Search Engine enables AI agents (like Cursor) to search **any website** — not just traditional search engines. By leveraging ClawBrowser's headless browser, it can execute JavaScript, render SPAs, and extract clean Markdown content from virtually any page.

## Features

- **Unlimited platforms** — AI dynamically constructs search URLs for any website
- **3 search modes**: Auto (AI picks best engine), Platform type, or Specific site
- **Full JS execution** — works with dynamic SPAs (Xiaohongshu, Zhihu, Bilibili, etc.)
- **Batch concurrent search** — query multiple engines simultaneously
- **No API keys required** — direct browser-based access
- **Cross-platform install** — bash script for Linux/macOS, PowerShell for Windows

## Supported Platform Categories

| Category | Platforms |
|----------|-----------|
| **Social** | Xiaohongshu, Zhihu, Weibo, Reddit, Douban, Tieba |
| **Video** | Bilibili, YouTube, Youku |
| **Tech** | GitHub, Stack Overflow, npm, PyPI, crates.io, Hacker News, MDN |
| **Academic** | Google Scholar, Semantic Scholar, PubMed |
| **News** | Google News, Toutiao, Brave News, Huxiu, 36Kr |
| **Finance** | Jisilu, Xueqiu, East Money |
| **Shopping** | JD.com, Amazon, Google Shopping |
| **Search Engines** | Google, Bing, Baidu, DuckDuckGo, Brave, Startpage, Ecosia |

## Prerequisites

Requires [ClawBrowser CLI](https://github.com/clawbrowser-io/clawbrowser).

**Linux / macOS:**
```bash
bash scripts/install.sh
```

**Windows (PowerShell):**
```powershell
.\scripts\install.ps1
```

Verify installation:
```bash
clawbrowser --help
```

## Usage

### Mode 1: Auto — general search

The AI analyzes your query intent and picks the best engine automatically.

```bash
# General web search
clawbrowser fetch "https://www.google.com/search?q=rust+async+programming" --wait 3000

# News search (past week)
clawbrowser fetch "https://www.google.com/search?q=AI+news&tbs=qdr:w&tbm=nws" --wait 3000
```

### Mode 2: Platform type

Specify a category and the AI selects the best platform for it.

```bash
# Social platform search
clawbrowser fetch "https://www.xiaohongshu.com/search_result?keyword=%E5%92%96%E5%95%A1%E6%8E%A8%E8%8D%90" --wait 5000

# Academic search
clawbrowser fetch "https://scholar.google.com/scholar?q=transformer+attention+mechanism" --no-js
```

### Mode 3: Specific site

Name the site and the AI constructs the search URL directly.

```bash
# GitHub repository search
clawbrowser fetch "https://github.com/search?q=headless+browser&type=repositories" --no-js

# Bilibili video search
clawbrowser fetch "https://search.bilibili.com/all?keyword=rust%E6%95%99%E7%A8%8B" --wait 5000
```

### Batch / multi-engine search

```bash
# Write URLs to a file (one per line)
# urls.txt:
# https://www.google.com/search?q=climate+change
# https://search.brave.com/search?q=climate+change
# https://duckduckgo.com/html/?q=climate+change

clawbrowser batch urls.txt -o ./results --concurrency 3
```

Output files are saved as `0000.md`, `0001.md`, etc. in the output directory.

## ClawBrowser Options

| Option | Default | Description |
|--------|---------|-------------|
| `-w, --wait <MS>` | 5000 | JS event loop wait time |
| `--no-js` | off | Skip JS (faster for static pages) |
| `-t, --timeout <SECS>` | 30 | HTTP and JS timeout |
| `--proxy <URL>` | none | HTTP or SOCKS5 proxy |
| `--user-agent <UA>` | Chrome UA | Custom User-Agent |
| `--cookie <COOKIE>` | none | Cookie header |
| `--header <K:V>` | none | Extra HTTP header (repeatable) |

### When to use `--no-js`

Static sites that work without JavaScript (faster):
- Google Scholar, GitHub, Stack Overflow, npm, PyPI, PubMed, MDN

Do **not** use `--no-js` for dynamic SPAs:
- Xiaohongshu, Zhihu, Bilibili, YouTube, Reddit, Weibo

### Choosing `--wait` values

| Site type | `--wait` | Examples |
|-----------|----------|---------|
| Static / SSR | 2000–3000 | GitHub, Stack Overflow |
| Light JS | 3000–5000 | Google, Brave, DuckDuckGo |
| Heavy SPA | 5000–8000 | Xiaohongshu, Zhihu, Bilibili |

## File Structure

```
fast-search-engine/
├── SKILL.md                    # AI agent skill definition
├── metadata.json               # Skill metadata
├── README.md                   # This file
├── CHANGELOG.md                # Version history
├── scripts/
│   ├── install.sh              # Linux/macOS installer
│   └── install.ps1             # Windows installer
└── references/
    ├── platforms.md            # Search URL patterns for all platforms
    ├── search-engines.md       # Search engine parameters & time filters
    └── strategies.md           # Intent-based engine selection & troubleshooting
```

## Integration with Cursor

This skill is designed for use as a [Cursor Agent Skill](https://docs.cursor.com). Place the skill directory in your Cursor skills folder and the AI will automatically use it when you ask to search for anything.

The `SKILL.md` file contains the full instruction set for the AI agent, including decision logic, URL construction patterns, and result handling.

## Troubleshooting

**Empty results:** Remove `--no-js` or increase `--wait`

**Captcha / 403 errors:** Switch engines, add `--proxy`, or change `--user-agent`

**Timeout errors:** Increase `-t 60` or decrease `-w 3000`

See [`references/strategies.md`](references/strategies.md) for detailed troubleshooting.

## License

MIT — see [LICENSE](LICENSE) for details.
