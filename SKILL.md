---
name: fast-search-engine
description: >-
  Multi-channel web search powered by ClawBrowser headless browser with JS
  execution. Searches any website including search engines, social platforms,
  content sites, forums, and more. Use when user asks to "search", "find",
  "look up", "research", "google", or asks to search from specific platforms
  like Xiaohongshu, Zhihu, Bilibili, GitHub, Reddit, YouTube, Weibo,
  Stack Overflow, Google Scholar, etc. Supports three modes: auto (AI picks
  best engine), platform type (social/academic/tech/news/video), or specific
  website. Do NOT use for searching within local files or code.
license: MIT
metadata:
  author: clawbrowser-io
  version: 1.0.0
  requires: clawbrowser CLI
---

# Fast Search Engine

Multi-channel web search via ClawBrowser headless browser. Construct `clawbrowser` commands to search any website, parse results as Markdown.

## Prerequisites

Before searching, verify clawbrowser is installed:

```bash
clawbrowser --help
```

If not found:
- Linux/macOS: `bash scripts/install.sh`
- Windows: `powershell scripts/install.ps1`

## ClawBrowser CLI

### fetch — single page

```
clawbrowser fetch <URL> [options]
```

| Option | Default | Description |
|--------|---------|-------------|
| `-o, --output <FILE>` | stdout | Output file path |
| `-t, --timeout <SECS>` | 30 | HTTP and JS timeout |
| `-w, --wait <MS>` | 5000 | Event loop wait for JS rendering |
| `--no-js` | off | Skip JS execution (faster, for static pages) |
| `--html` | off | Output raw HTML instead of Markdown |
| `--user-agent <UA>` | Chrome UA | Custom User-Agent string |
| `--cookie <COOKIE>` | none | Cookie header value |
| `--header <K:V>` | none | Extra HTTP header (repeatable) |
| `--proxy <URL>` | none | HTTP or SOCKS5 proxy |
| `-v` | off | Verbose debug logging |

### batch — concurrent multi-page

```
clawbrowser batch <URL_FILE> [options]
```

| Option | Default | Description |
|--------|---------|-------------|
| `-o, --output <DIR>` | ./output | Output directory (files: 0000.md, 0001.md, ...) |
| `--concurrency <N>` | 10 | Max concurrent requests |
| `-t, --timeout <SECS>` | 30 | Per-page timeout |
| `-w, --wait <MS>` | 5000 | JS wait per page |
| `--no-js` | off | Disable JS for all pages |
| `--proxy <URL>` | none | Proxy for all requests |

URL_FILE format: one URL per line. Lines starting with `#` are comments. Empty lines are skipped.

## Search Modes

### Mode 1: Auto

When the user says "search xxx" without specifying a platform:

1. Analyze intent: general / academic / tech / news / social / finance / shopping
2. Select 1-2 best engines for the intent (see `references/strategies.md`)
3. Construct the search URL with proper query encoding
4. Run: `clawbrowser fetch "<URL>" --wait 3000`
5. Extract titles, URLs, and snippets from the Markdown output
6. Summarize top results for the user

Default engine for general searches: Google (`https://www.google.com/search?q=<encoded_query>`)

### Mode 2: Platform Type

When the user specifies a category like "search social platforms for xxx":

| Type | Primary Platforms | Fallback |
|------|-------------------|----------|
| social | Xiaohongshu, Zhihu, Reddit, Weibo | Google `site:` operator |
| academic | Google Scholar, Semantic Scholar | Google `site:arxiv.org` |
| tech | GitHub, Stack Overflow, Hacker News | DuckDuckGo `!bang` shortcuts |
| news | Google News, Brave News | Google `tbm=nws` |
| video | YouTube, Bilibili | Google `tbm=vid` |
| finance | Jisilu, Xueqiu, East Money | WolframAlpha for stock/currency |
| shopping | JD.com, Amazon | Google Shopping `tbm=shop` |

Steps:
1. Map the user's category to platforms from the table above
2. Consult `references/platforms.md` for exact URL patterns and JS requirements
3. Pick top 1-2 platforms, construct URLs
4. For multi-platform: write URLs to temp file, use `clawbrowser batch`

### Mode 3: Specific Site

When the user names a website like "search Xiaohongshu for xxx":

1. Look up the site's search URL in `references/platforms.md`
2. If not listed, construct the URL from your own knowledge
3. If still unsure, fall back to Google: `site:<domain> <query>`
4. Choose `--no-js` for static sites, default (with JS) for dynamic sites
5. Adjust `--wait` based on site complexity (3000-8000ms)

## Key Examples

```bash
# General web search
clawbrowser fetch "https://www.google.com/search?q=rust+async+programming" --wait 3000

# Chinese social platform — Xiaohongshu
clawbrowser fetch "https://www.xiaohongshu.com/search_result?keyword=%E5%92%96%E5%95%A1%E6%8E%A8%E8%8D%90" --wait 5000

# Academic paper search
clawbrowser fetch "https://scholar.google.com/scholar?q=transformer+attention+mechanism" --no-js

# Specific site via Google site: operator
clawbrowser fetch "https://www.google.com/search?q=site:zhihu.com+%E5%A6%82%E4%BD%95%E5%AD%A6%E7%BC%96%E7%A8%8B" --wait 3000

# Tech platform — GitHub
clawbrowser fetch "https://github.com/search?q=headless+browser&type=repositories" --no-js

# Video platform — Bilibili
clawbrowser fetch "https://search.bilibili.com/all?keyword=rust%E6%95%99%E7%A8%8B" --wait 5000

# News search with time filter (past week)
clawbrowser fetch "https://www.google.com/search?q=AI+news&tbs=qdr:w&tbm=nws" --wait 3000

# Multi-engine batch search
echo "https://www.google.com/search?q=climate+change" > /tmp/urls.txt
echo "https://search.brave.com/search?q=climate+change" >> /tmp/urls.txt
echo "https://duckduckgo.com/html/?q=climate+change" >> /tmp/urls.txt
clawbrowser batch /tmp/urls.txt -o /tmp/results --concurrency 3

# Privacy-focused search
clawbrowser fetch "https://duckduckgo.com/html/?q=encryption+tools" --no-js

# Search with proxy (for region-restricted content)
clawbrowser fetch "https://www.google.com/search?q=test" --proxy socks5://127.0.0.1:1080
```

## Result Handling

- ClawBrowser outputs clean Markdown by default — no raw HTML to parse
- For search result pages: extract page titles, destination URLs, and text snippets
- Present a concise summary of top results to the user
- If results are empty or blocked by anti-bot measures:
  1. Retry with a different search engine
  2. Add `--proxy` if the site is region-restricted
  3. Try `--user-agent` with a different browser UA string
  4. Use Google `site:` operator as universal fallback

## Additional References

For detailed information, consult these files as needed:
- `references/platforms.md` — Social, video, tech, academic, news, shopping platform URLs and parameters
- `references/search-engines.md` — Traditional search engine parameters, time filters, region settings
- `references/strategies.md` — Intent-based engine selection, advanced operators, troubleshooting
