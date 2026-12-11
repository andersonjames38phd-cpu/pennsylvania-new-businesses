#!/usr/bin/env bash
# Pennsylvania New Business Registrations - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~pennsylvania-new-businesses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New businesses in the latest 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 30,
    "maxResults": 1000
  }'

# 2. New LLCs in Allegheny County this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 7,
    "counties": [
      "Allegheny"
    ],
    "entityTypes": [
      "limited liability"
    ],
    "maxResults": 500
  }'

# 3. New construction and contracting companies (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 30,
    "keywords": [
      "construction",
      "contracting",
      "roofing"
    ],
    "maxResults": 200
  }'
