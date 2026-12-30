#!/usr/bin/env bash
# Interencheres Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/interencheres/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.interencheres.com/art-decoration/mytika-honfleur-vente-de-prestige-686253/lot-90430290.html
