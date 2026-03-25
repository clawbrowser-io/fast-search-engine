# Search Engine Reference

Parameters and URL patterns for traditional search engines. AI should construct URLs dynamically — this file is a quick reference for engine-specific parameters.

---

## Google

Base: `https://www.google.com/search?q={q}`

### Search type (tbm parameter)

| tbm | Type |
|-----|------|
| _(omit)_ | Web (default) |
| `nws` | News |
| `isch` | Images |
| `vid` | Videos |
| `shop` | Shopping |
| `bks` | Books |

Google Scholar: `https://scholar.google.com/scholar?q={q}` (separate domain)

### Time filters (tbs parameter)

| tbs | Period |
|-----|--------|
| `qdr:h` | Past hour |
| `qdr:d` | Past 24 hours |
| `qdr:w` | Past week |
| `qdr:m` | Past month |
| `qdr:y` | Past year |
| `cdr:1,cd_min:1/1/2024,cd_max:12/31/2024` | Custom date range |

### Language and region

| Parameter | Example | Description |
|-----------|---------|-------------|
| `hl=en` | `&hl=en` | Interface language |
| `lr=lang_zh-CN` | `&lr=lang_zh-CN` | Result language |
| `cr=countryCN` | `&cr=countryCN` | Country filter |
| `gl=us` | `&gl=us` | Geolocation |

### Google HK

`https://www.google.com.hk/search?q={q}` — may return more Chinese-language results.

---

## Bing

Base: `https://www.bing.com/search?q={q}`

| Parameter | Description |
|-----------|-------------|
| `ensearch=0` | Chinese mode: `https://cn.bing.com/search?q={q}&ensearch=0` |
| `ensearch=1` | International mode: `https://cn.bing.com/search?q={q}&ensearch=1` |
| `filters=ex1:"ez1"` | Past 24 hours |
| `filters=ex1:"ez2"` | Past week |
| `filters=ex1:"ez3"` | Past month |

---

## Baidu

Base: `https://www.baidu.com/s?wd={q}`

| Parameter | Description |
|-----------|-------------|
| `pn=0` | Page offset (0, 10, 20...) |
| `rn=10` | Results per page |
| `gpc=stf=<timestamp>,<timestamp>` | Date range filter |

Baidu Xueshu (学术): `https://xueshu.baidu.com/s?wd={q}`

---

## DuckDuckGo

Base: `https://duckduckgo.com/html/?q={q}` (HTML version, best for scraping)

Use `html/` path — the default `/?q=` requires heavy JS.

### Region and safety

| Parameter | Description |
|-----------|-------------|
| `kl=cn-zh` | China, Chinese |
| `kl=us-en` | US, English |
| `kp=1` | Strict SafeSearch |
| `kp=-1` | SafeSearch off |
| `ia=web` | Web results |
| `ia=news` | News |
| `ia=images` | Images |

### Bangs (instant redirects)

| Bang | Target |
|------|--------|
| `!g` | Google |
| `!gh` | GitHub |
| `!so` | Stack Overflow |
| `!w` | Wikipedia |
| `!yt` | YouTube |
| `!mdn` | MDN Web Docs |
| `!npm` | npm |
| `!pypi` | PyPI |
| `!docker` | Docker Hub |
| `!a` | Amazon |

Usage: `https://duckduckgo.com/html/?q=!gh+tensorflow`

---

## Brave Search

Base: `https://search.brave.com/search?q={q}`

| Parameter | Description |
|-----------|-------------|
| `tf=pw` | Past week |
| `tf=pm` | Past month |
| `tf=py` | Past year |
| `source=web` | Web (default) |
| `source=news` | News |
| `source=images` | Images |
| `source=videos` | Videos |
| `safesearch=strict` | Strict SafeSearch |

Independent index — not based on Google or Bing.

---

## Startpage

Base: `https://www.startpage.com/sp/search?query={q}`

| Parameter | Description |
|-----------|-------------|
| `cat=web` | Web (default) |
| `cat=images` | Images |
| `cat=video` | Videos |
| `cat=news` | News |
| `time=day` | Past 24 hours |
| `time=week` | Past week |
| `time=month` | Past month |
| `time=year` | Past year |
| `language=english` | English results |

Uses Google results with privacy. No tracking.

---

## Yahoo

Base: `https://search.yahoo.com/search?p={q}`

Limited scraping value — mostly redirects to Bing results.

---

## Ecosia

Base: `https://www.ecosia.org/search?q={q}`

Tree-planting search engine. Uses Bing index.

---

## Qwant

Base: `https://www.qwant.com/?q={q}`

EU-based, GDPR compliant. Independent index.

---

## Sogou

Base: `https://sogou.com/web?query={q}`

Sogou WeChat search: `https://wx.sogou.com/weixin?type=2&query={q}` — searches WeChat public articles.

---

## 360 Search

Base: `https://www.so.com/s?q={q}`

Chinese search engine by Qihoo 360.

---

## WolframAlpha

Base: `https://www.wolframalpha.com/input?i={q}`

Not a traditional search engine — computational knowledge engine. Best for:
- Math: `integrate x^2 dx`
- Conversions: `100 USD to CNY`
- Stocks: `AAPL stock`
- Weather: `weather in Beijing`
- Science: `molar mass of H2SO4`

---

## Privacy Engine Comparison

| Engine | Tracking | Index | Best for |
|--------|----------|-------|----------|
| DuckDuckGo | None | Bing + own | Daily private search |
| Startpage | None | Google | Google results + privacy |
| Brave | None | Own | Independent results |
| Qwant | None | Own | EU compliance |
| Ecosia | Minimal | Bing | Eco-conscious search |
