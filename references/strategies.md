# Search Strategies, Advanced Operators & Troubleshooting

## Intent-Based Engine Selection

When the user doesn't specify a platform, pick based on search intent:

| Intent | Primary Engine | Secondary | Rationale |
|--------|---------------|-----------|-----------|
| General knowledge | Google | DuckDuckGo | Best coverage |
| Latest news | Google News (`tbm=nws&tbs=qdr:d`) | Brave News | Real-time indexing |
| Academic papers | Google Scholar | Semantic Scholar | Largest academic index |
| Code / tech | GitHub | Stack Overflow | Developer-focused |
| Chinese content | Baidu or Google HK | Sogou, Bing CN | Better Chinese NLP |
| Social opinions | Xiaohongshu, Zhihu | Reddit | User-generated content |
| Product reviews | Xiaohongshu | Google Shopping | Consumer perspective |
| Video tutorials | YouTube, Bilibili | Google (`tbm=vid`) | Video platforms |
| Privacy-sensitive | DuckDuckGo | Startpage, Brave | No tracking |
| Price comparison | Google Shopping (`tbm=shop`) | JD.com, Amazon | E-commerce |
| Finance / investment | Jisilu, Xueqiu | East Money, WolframAlpha | Chinese investment community |
| Math / science | WolframAlpha | Google Scholar | Computational answers |
| WeChat articles | Sogou WeChat (`wx.sogou.com`) | — | Only index of WeChat public content |

### Decision Flow

1. **Is the query about a specific platform?** → Mode 3 (specific site)
2. **Does the user specify a category?** → Mode 2 (platform type)
3. **Otherwise** → Analyze keywords:
   - Academic terms (论文, paper, research, study) → Google Scholar
   - Code terms (library, framework, package, bug) → GitHub / Stack Overflow
   - News terms (news, 新闻, latest, breaking) → Google News
   - Social terms (推荐, 评价, review, opinion) → Xiaohongshu / Reddit
   - Shopping terms (buy, price, 价格, 多少钱) → Google Shopping / JD.com
   - Finance terms (stock, fund, bond, 股票, 基金, 理财, 套利) → Jisilu / Xueqiu
   - Default → Google web search

---

## Advanced Search Operators

### Universal operators (work on most engines)

| Operator | Example | Description |
|----------|---------|-------------|
| `"..."` | `"machine learning"` | Exact phrase match |
| `-` | `python -snake` | Exclude term |
| `OR` | `cat OR dog` | Either term |
| `site:` | `site:github.com react` | Search within specific domain |
| `filetype:` | `filetype:pdf annual report` | Specific file type |

### Google-specific operators

| Operator | Example | Description |
|----------|---------|-------------|
| `intitle:` | `intitle:tutorial python` | Term must appear in title |
| `inurl:` | `inurl:api documentation` | Term in URL |
| `intext:` | `intext:configuration guide` | Term in page body |
| `related:` | `related:github.com` | Sites similar to domain |
| `cache:` | `cache:example.com` | Google's cached version |
| `*` | `how to * in python` | Wildcard |
| `..` | `laptop $500..$1000` | Numeric range |

### Combining operators

```
"machine learning" site:arxiv.org filetype:pdf 2024
```

```
site:github.com python stars:>1000 -archived
```

```
intitle:tutorial (react OR vue) -"getting started"
```

---

## Multi-Engine Cross-Validation

For important research, search the same query across 2-3 engines to reduce bias:

```bash
echo "https://www.google.com/search?q=climate+change+impact" > /tmp/cross.txt
echo "https://search.brave.com/search?q=climate+change+impact" >> /tmp/cross.txt
echo "https://duckduckgo.com/html/?q=climate+change+impact" >> /tmp/cross.txt
clawbrowser batch /tmp/cross.txt -o /tmp/cross-results --concurrency 3
```

Then compare results from `0000.md`, `0001.md`, `0002.md` to identify consensus and divergence.

---

## ClawBrowser Parameter Selection Guide

### When to use --no-js

Use `--no-js` for faster results when the target page works without JavaScript:
- Google Scholar, GitHub, Stack Overflow, npm, PyPI, crates.io, PubMed, MDN
- DuckDuckGo HTML version (`/html/?q=`)
- Douban search

Do NOT use `--no-js` for dynamic sites:
- Xiaohongshu, Zhihu, Weibo, Reddit, Bilibili, YouTube
- Google web search (main), Brave Search
- Any SPA (Single Page Application)

### Choosing --wait values

| Site complexity | --wait | Examples |
|----------------|--------|----------|
| Static / SSR | 2000-3000 | Google Scholar, GitHub, Stack Overflow |
| Light JS | 3000-5000 | Google web, Brave, DuckDuckGo |
| Heavy SPA | 5000-8000 | Xiaohongshu, Zhihu, Bilibili, YouTube |

### When to use --proxy

- Site returns different results by region (Google country-specific)
- Site is blocked in the user's region
- Anti-bot measures triggered (403, captcha)

### When to change --user-agent

- Default Chrome UA works for most sites
- Some sites block headless browser UAs — try mobile UA:
  `--user-agent "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15"`

---

## Troubleshooting

### Empty results

| Symptom | Cause | Solution |
|---------|-------|----------|
| Blank Markdown output | JS not executed | Remove `--no-js` flag |
| Only boilerplate HTML | Page needs longer render | Increase `--wait` to 8000 |
| "Please enable JavaScript" | JS was disabled | Remove `--no-js` |
| Captcha / verification page | Anti-bot detection | Switch to different engine; add `--proxy`; change `--user-agent` |

### Blocked / 403 errors

1. Try a different search engine (Google → Brave → DuckDuckGo)
2. Add proxy: `--proxy socks5://127.0.0.1:1080`
3. Use mobile UA: `--user-agent "Mozilla/5.0 (iPhone; ...)"`
4. Reduce request frequency (avoid rapid repeated searches)
5. Use Google `site:` operator as last resort

### Timeout errors

1. Increase timeout: `-t 60`
2. Decrease wait: `-w 3000` (page may not need full render)
3. Add `--no-js` if the page works statically
4. Check network connectivity and proxy settings

### Garbled / encoding issues

ClawBrowser handles encoding automatically (gzip, brotli, deflate). If output appears garbled:
1. Check if the site requires specific cookies or headers
2. Try adding `--header "Accept-Language:zh-CN,zh;q=0.9,en;q=0.8"`
3. Some sites may need `--cookie` for proper content delivery

### Batch mode issues

- URL file must have one URL per line, UTF-8 encoded
- Lines starting with `#` are treated as comments
- Output files are named `0000.md`, `0001.md`, etc. in order
- If one URL fails, others still complete (errors logged, not fatal)
- Reduce `--concurrency` if hitting rate limits
