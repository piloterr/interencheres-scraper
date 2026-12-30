<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=interencheres-scraper"><img src="images/banner.png" alt="Interencheres Scraper API by Piloterr – scrape Interencheres data as JSON" width="100%"></a>
</p>

# Interencheres Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Interencheres Scraper API** lets you extract public data from Interencheres as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Interencheres Ad API** — Read one Interencheres auction lot from its URL: title, full description, estimate range, photos, auction house and sale date.
- **Interencheres Search API** — Search auction lots on Interencheres, the French auction platform, by keyword: title, estimate, photo, auction house and sale date.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Interencheres Ad API](#interencheres-ad-api) | `/v2/interencheres/ad` | 200 | Read one Interencheres auction lot from its URL |
| [Interencheres Search API](#interencheres-search-api) | `/v2/interencheres/search` | 200 | Search auction lots on Interencheres, the French auction platform, by keyword |

## Table of contents

- [How it works](#how-it-works)
- [Interencheres Ad API](#interencheres-ad-api)
- [Interencheres Search API](#interencheres-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Interencheres Ad API

Read one Interencheres auction lot from its URL: title, full description, estimate range, photos, auction house and sale date.

`GET | POST https://api.piloterr.com/v2/interencheres/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a lot on interencheres.com, ending in lot-{id}.html, such as a url value returned by Interencheres Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/interencheres/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.interencheres.com/art-decoration/mytika-honfleur-vente-de-prestige-686253/lot-90430290.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type InterencheresAd = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  seller?: string;
  ends_at?: string;
  currency?: string;
  lot_number?: unknown;
  description?: string;
  estimate_max?: number;
  estimate_min?: number;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.interencheres.com/art-decoration/mytika-honfleur-vente-de-prestige-686253/lot-90430290.html",
});

const response = await fetch(`https://api.piloterr.com/v2/interencheres/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as InterencheresAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/interencheres/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.interencheres.com/art-decoration/mytika-honfleur-vente-de-prestige-686253/lot-90430290.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "90393788",
  "url": "https://www.interencheres.com/art-decoration/importants-diamants-bijoux-signes-haute-joaillerie-montres-de-prestige-685857/lot-90393788.html",
  "image": "https://thumbor-indbupload.interencheres.com/gbA_3VFj9QF9CcAIAx_fQUbkDS4=/160x120/smart/2026/12/08/101226_970046609_1360c91ec035ac45d81d0…",
  "price": 400,
  "title": "Montre vintage boîtier carré à bords biseautés en or jaune, …",
  "images": [
    "https://thumbor-indbupload.interencheres.com/gbA_3VFj9QF9CcAIAx_fQUbkDS4=/160x120/smart/2026/12/08/101226_970046609_1360c91ec035ac45d81d0…",
    "https://thumbor-indbupload.interencheres.com/pkt2Qtx1orrIF6B8R-rvg--Ajuk=/160x120/smart/2026/12/08/101227_424560193_146f14baf57a1c576e82e…"
  ],
  "seller": "example",
  "ends_at": "31/12/2026",
  "currency": "EUR",
  "lot_number": null,
  "description": "Montre vintage boîtier carré à bords biseautés en or jaune, cadran crème, mouvement mécanique (fonctionne sans garantie), bracelet cuir n…",
  "estimate_max": 600,
  "estimate_min": 400,
  "price_display": "400 € - 600 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Identifier of the lot, taken from its URL. |
| `url` | string | URL of the lot. |
| `image` | string | URL of the first photo. |
| `price` | integer | Low end of the estimate, in euros. |
| `title` | string | Title of the lot; long titles are cut as on the site. |
| `images` | string[] | URLs of the photos. |
| `seller` | string | Auction house selling the lot. |
| `ends_at` | string | Sale date as DD/MM/YYYY, or null. |
| `currency` | string | EUR when a price is given. |
| `lot_number` | null | Lot number in the sale, when the title carries it; often null. |
| `description` | string | Full description of the lot. |
| `estimate_max` | integer | High estimate in euros. |
| `estimate_min` | integer | Low estimate in euros. |
| `price_display` | string | Estimate as displayed, such as a range. |

## Interencheres Search API

Search auction lots on Interencheres, the French auction platform, by keyword: title, estimate, photo, auction house and sale date.

`GET | POST https://api.piloterr.com/v2/interencheres/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or the URL of an Interencheres lot search (path ending in /recherche/lots), which keeps its filters. Up to 500 characters. |
| `page` | number | — | Result page, starting at 1. A value above 1 replaces the page number of a search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/interencheres/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "violon",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type InterencheresSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    seller?: string;
    ends_at?: unknown;
    lot_number?: unknown;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "violon",
});

const response = await fetch(`https://api.piloterr.com/v2/interencheres/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as InterencheresSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/interencheres/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "violon"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "90548657",
      "url": "https://www.interencheres.com/art-decoration/les-aubaines-de-noel-697215/lot-90548657.html",
      "image": "https://thumbor-indbupload.interencheres.com/RHdGqeAbsaIXqdLgy4_0EKU_Ar0=/fit-in/400x400/2026/12/18/122415_810076675_692f50fa6ff1d77e3b70…",
      "price": 5,
      "title": "Violon 4/4 Mirecourt vers 1920/1930",
      "seller": "example",
      "ends_at": null,
      "lot_number": null,
      "price_display": "5 €"
    },
    {
      "id": "90548661",
      "url": "https://www.interencheres.com/art-decoration/les-aubaines-de-noel-697215/lot-90548661.html",
      "image": "https://thumbor-indbupload.interencheres.com/u9KQtmlb0Oz5WhD1IQTBXgp0ZdE=/fit-in/400x400/2026/12/18/122425_676843871_26f5cf92a0aa93a72c98…",
      "price": 5,
      "title": "Ensemble de 5 archets de violons",
      "seller": "example",
      "ends_at": null,
      "lot_number": null,
      "price_display": "5 €"
    }
  ],
  "pagination": {
    "next": "https://www.interencheres.com/recherche/lots?search=violon&page=2",
    "page": 1,
    "per_page": 47,
    "total_pages": 7,
    "total_results": 317
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Lots of the page: id, title, url, price and price_display in euros, image, seller (the auction house), ends_at (sale date as DD/MM/YYYY, or null) and lot_number |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].seller` | string |  |
| `results[].ends_at` | null |  |
| `results[].lot_number` | null |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (lots on this page), total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Interencheres plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Interencheres?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/interencheres/ad` **200**, `/v2/interencheres/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper) for plans.

### What data does the Interencheres API return?

Each endpoint returns structured JSON: **Interencheres Ad** — `id`, `url`, `image`, `price`, `title`, `images`; **Interencheres Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Interencheres results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=interencheres-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=interencheres-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=interencheres-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Interencheres is a trademark of its respective owner. This repository is not affiliated with or endorsed by Interencheres. Examples are released under the MIT license.</sub>
