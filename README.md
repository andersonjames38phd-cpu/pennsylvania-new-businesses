# Pennsylvania New Business Registrations: PA LLC and Corporation Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/pennsylvania-new-businesses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new Pennsylvania business registrations from the Department of State with company name, entity type, registration date, address, county, organizer or incorporator name and map point.** LLCs, corporations, nonprofits, partnerships and foreign entities. Filter by entity type, county, city or keyword. No API key.

Pennsylvania registered 8,520 new businesses between 2 November and 1 December: 7,355 LLCs, 547 business corporations and 307 nonprofits. Philadelphia (1,587), Allegheny (788) and Montgomery (614) counties led.

**Try it now →** [apify.com/Turboextract/pennsylvania-new-businesses](https://apify.com/Turboextract/pennsylvania-new-businesses)

---

## Why this exists

- The Pennsylvania Department of State file lists every registered business, one row per organizer, refreshed weekly.
- A filing with several organizers appears several times, and names come in mixed case and upper case.
- The newest rows lag the calendar, so a plain date filter misses the latest week.
- Accountants, banks and agencies want each week's new PA companies by county in one sheet.

---

## Who this is for

- **Accountants, bookkeepers and payroll** firms
- **Business banking, merchant services and insurance** reps
- **Web design, marketing and branding** agencies
- **Office, telecom and software** vendors selling to new companies
- **Researchers** tracking business formation by county

---

## What you get

```json
{
  "businessName": "HOLSBERG SONS INVESTMENT LLC",
  "filingNumber": "0016093800",
  "entityType": "Domestic Limited Liability Company",
  "registrationDate": "2026-12-01",
  "address": "3140 Levick St",
  "city": "Philadelphia",
  "state": "PA",
  "zip": "19149-3136",
  "county": "Philadelphia",
  "contacts": [{ "name": "Carlos Holsberg", "role": "Organizer" }],
  "latitude": 40.02909,
  "longitude": -75.05878
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[PA Department of State registrations] --> C[One row per filing, contacts merged] --> D[Newest businesses first]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Registered within days**, like 30.
3. Add **Counties**, like `Allegheny`, or **Keywords**, like `construction`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~pennsylvania-new-businesses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"registeredWithinDays": 7, "counties": ["Philadelphia"], "maxResults": 1000}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/pennsylvania-new-businesses").call(run_input={"entityTypes": ["limited liability"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["city"], row["registrationDate"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `registeredWithinDays` | 30 | Registered in the last N days of the file |
| `entityTypes` | – | Words in the entity type |
| `counties` | – | Pennsylvania counties |
| `cities` | – | Cities in the address |
| `keywords` | – | Words in the business name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 new businesses cost $2.

| Option | 1,000 new businesses |
|---|---|
| **Pennsylvania New Business Registrations** | **$2** |
| Paid new business lead lists | $50 to $300 per month |
| Searching the state portal by hand | hours every week |

---

## Common use cases

- **Weekly new company outreach** for services every new business needs
- **County territories** for field sales
- **Industry lists** using name keywords like trucking, cleaning or realty
- **Formation trends** by county, entity type and week
- **Datasets** on Pennsylvania business formation for research or AI

---

## Tips for best results

- The state refreshes the file weekly, so the window is counted back from the newest registration in it.
- Schedule a weekly run with **Registered within days** at 7.
- A filing with several organizers comes back as one row with every contact in `contacts`.

---

## Pairs well with

- [Philadelphia Building Permits](https://apify.com/Turboextract/philadelphia-building-permits): contractor and construction leads in Philadelphia
- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new companies in Colorado, Connecticut, New York, Oregon and Texas
- [Startup Funding Leads](https://apify.com/Turboextract/startup-funding-leads): companies that just raised money

---

## FAQ

**Do I need a key?** No. The actor reads the Pennsylvania Department of State registered businesses file on Open Data Pennsylvania.

**Are phone numbers or emails included?** No. The state does not publish them. Pair with an enrichment tool to add contact details.

**Whose address is it?** The address the business gave at registration.

**What counts as new?** A business whose creation date falls in your window.

---

## SEO keywords

Pennsylvania new business registrations, new LLC Pennsylvania, PA new businesses list, Pennsylvania business leads, new companies Pennsylvania, PA Department of State business search, Philadelphia new businesses, Pittsburgh new LLCs

---

## Support

- Actor page: https://apify.com/Turboextract/pennsylvania-new-businesses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
