# Platform Search URL Reference

Search URL patterns for social, content, and specialized platforms. This is a reference for the AI — not an exhaustive list. For unlisted sites, construct the URL from your own knowledge or use Google `site:` as fallback.

Legend:
- **JS**: requires JavaScript execution (omit `--no-js`)
- **Static**: works with `--no-js` for faster results
- **Login**: requires authentication — use fallback instead
- **wait**: recommended `--wait` value in ms

---

## Social / Community

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| Xiaohongshu (小红书) | `https://www.xiaohongshu.com/search_result?keyword={q}` | JS | 5000 | Free to browse without login; some content may show login prompt |
| Zhihu (知乎) | `https://www.zhihu.com/search?type=content&q={q}` | JS | 5000 | Search results visible without login; answers may be truncated |
| Weibo (微博) | `https://s.weibo.com/weibo?q={q}` | JS | 5000 | Basic results without login; some features restricted |
| Reddit | `https://www.reddit.com/search/?q={q}` | JS | 5000 | Fully accessible without login |
| Douban (豆瓣) | `https://www.douban.com/search?q={q}` | Static | 3000 | Books/movies/music reviews; works without JS |
| X / Twitter | Login required | — | — | **Fallback**: `https://www.google.com/search?q=site:x.com+{q}` |
| Tieba (百度贴吧) | `https://tieba.baidu.com/f/search/res?qw={q}` | JS | 3000 | Forum search; basic results without login |
| V2EX | `https://www.google.com/search?q=site:v2ex.com+{q}` | — | 3000 | No native search; use Google site: |

### Zhihu search type parameter

| type | Description |
|------|-------------|
| `content` | All content (default) |
| `people` | Users |
| `columns` | Columns/blogs |
| `topics` | Topics |

---

## Video

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| Bilibili (B站) | `https://search.bilibili.com/all?keyword={q}` | JS | 5000 | Video search; accessible without login |
| YouTube | `https://www.youtube.com/results?search_query={q}` | JS | 5000 | Fully accessible; heavy JS rendering |
| Youku (优酷) | `https://so.youku.com/search_video/q_{q}` | JS | 5000 | Chinese video platform |

---

## Tech / Developer

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| GitHub | `https://github.com/search?q={q}&type=repositories` | Static | 3000 | Change `type=` for: repositories, code, issues, users |
| Stack Overflow | `https://stackoverflow.com/search?q={q}` | Static | 3000 | Q&A for programming |
| npm | `https://www.npmjs.com/search?q={q}` | Static | 3000 | Node.js packages |
| PyPI | `https://pypi.org/search/?q={q}` | Static | 3000 | Python packages |
| crates.io | `https://crates.io/search?q={q}` | Static | 3000 | Rust packages |
| Hacker News | `https://hn.algolia.com/?q={q}` | JS | 3000 | Tech news and discussions |
| MDN Web Docs | `https://developer.mozilla.org/en-US/search?q={q}` | Static | 3000 | Web dev documentation |
| Dev.to | `https://dev.to/search?q={q}` | Static | 3000 | Developer community posts |

### GitHub type parameter

| type | Description |
|------|-------------|
| `repositories` | Repos (default) |
| `code` | Source code |
| `issues` | Issues and PRs |
| `discussions` | Discussions |
| `users` | User profiles |

---

## Academic / Research

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| Google Scholar | `https://scholar.google.com/scholar?q={q}` | Static | 3000 | Academic papers; may show captcha under heavy use |
| Semantic Scholar | `https://www.semanticscholar.org/search?q={q}` | JS | 5000 | AI-powered academic search |
| arXiv | No native search | — | — | **Fallback**: `https://www.google.com/search?q=site:arxiv.org+{q}` |
| PubMed | `https://pubmed.ncbi.nlm.nih.gov/?term={q}` | Static | 3000 | Biomedical literature |
| CNKI (知网) | Login required | — | — | **Fallback**: `https://www.google.com/search?q=site:cnki.net+{q}` |

---

## News / Media

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| Google News | `https://www.google.com/search?q={q}&tbm=nws` | JS | 3000 | Add `&tbs=qdr:d` for past 24h |
| Toutiao (今日头条) | `https://so.toutiao.com/search?keyword={q}` | JS | 5000 | Chinese news aggregator |
| Brave News | `https://search.brave.com/search?q={q}&source=news` | JS | 3000 | Independent news index |
| Huxiu (虎嗅) | `https://www.huxiu.com/search?s={q}` | JS | 3000 | Chinese tech/business media |
| 36Kr | `https://36kr.com/search/articles/{q}` | JS | 5000 | Chinese startup/tech news |

---

## Finance / Investment

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| Jisilu (集思录) | `https://www.jisilu.cn/search?q={q}` | JS | 5000 | Chinese investment community; bonds, funds, arbitrage |
| Xueqiu (雪球) | `https://xueqiu.com/k?q={q}` | JS | 5000 | Chinese stock/investment discussions |
| East Money (东方财富) | `https://so.eastmoney.com/web/s?keyword={q}` | JS | 5000 | Chinese financial data and news |

---

## Shopping / E-commerce

| Platform | Search URL | JS | wait | Notes |
|----------|-----------|-----|------|-------|
| JD.com (京东) | `https://search.jd.com/Search?keyword={q}` | JS | 5000 | Major Chinese e-commerce |
| Amazon | `https://www.amazon.com/s?k={q}` | JS | 5000 | May vary by region (.co.uk, .co.jp, etc.) |
| Taobao (淘宝) | Login required | — | — | **Fallback**: `https://www.google.com/search?q=site:taobao.com+{q}` |
| Google Shopping | `https://www.google.com/search?q={q}&tbm=shop` | JS | 3000 | Price comparison |

---

## Universal Fallback

For any platform not listed above or requiring login:

```bash
clawbrowser fetch "https://www.google.com/search?q=site:<domain>+<query>" --wait 3000
```

This leverages Google's index of the target site, works without login, and is the most reliable fallback for any website.
