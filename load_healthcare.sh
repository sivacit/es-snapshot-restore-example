#!/usr/bin/env bash
# Load sample Synthea-like healthcare data into Elasticsearch 7.4.2
# USAGE: ES_URL=http://localhost:9200 ./load_healthcare.sh
set -euo pipefail

ES_URL="${ES_URL:-http://localhost:9200}"
AUTH_OPT="${ES_AUTH:-}" # e.g., set ES_AUTH='-u elastic:password' if security is enabled

echo "Creating indices with mappings..."
curl -sS $AUTH_OPT -X PUT "$ES_URL/hc-patients" -H 'Content-Type: application/json' --data-binary @hc-patients-mapping.json
echo
curl -sS $AUTH_OPT -X PUT "$ES_URL/hc-encounters" -H 'Content-Type: application/json' --data-binary @hc-encounters-mapping.json
echo
curl -sS $AUTH_OPT -X PUT "$ES_URL/hc-observations" -H 'Content-Type: application/json' --data-binary @hc-observations-mapping.json
echo

echo "Bulk indexing data..."
curl -sS $AUTH_OPT -X POST "$ES_URL/_bulk" -H 'Content-Type: application/x-ndjson' --data-binary @patients-bulk.ndjson
echo
curl -sS $AUTH_OPT -X POST "$ES_URL/_bulk" -H 'Content-Type: application/x-ndjson' --data-binary @encounters-bulk.ndjson
echo
curl -sS $AUTH_OPT -X POST "$ES_URL/_bulk" -H 'Content-Type: application/x-ndjson' --data-binary @observations-bulk.ndjson
echo

echo "Refreshing indices..."
curl -sS $AUTH_OPT -X POST "$ES_URL/hc-patients/_refresh"
echo
curl -sS $AUTH_OPT -X POST "$ES_URL/hc-encounters/_refresh"
echo
curl -sS $AUTH_OPT -X POST "$ES_URL/hc-observations/_refresh"
echo

echo "Done. Example queries:"
echo "  curl -sS $AUTH_OPT \"$ES_URL/hc-observations/_search\" -H 'Content-Type: application/json' -d '{\"query\":{\"term\":{\"code\":{\"value\":\"8480-6\"}}}}' | jq .hits.hits[]._source"
echo "  curl -sS $AUTH_OPT \"$ES_URL/hc-encounters/_search\" -H 'Content-Type: application/json' -d '{\"query\":{\"match\":{\"reason\":\"hypertension\"}}}' | jq .hits.hits[]._source"
