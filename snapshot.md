#### Create Snapshot Repository
#### This script creates a snapshot repository in Elasticsearch using a filesystem location.
```
curl -X PUT "http://localhost:9200/_snapshot/hcrepo" \
  -H 'Content-Type: application/json' -d '{
  "type": "fs",
  "settings": { "location": "/snapshots", "compress": true }
}'
```

####  Verify the repository
```
curl -X POST "http://localhost:9200/_snapshot/hcrepo/_verify?pretty"
```

####  Create a snapshot
```
SNAP="hcpatients-$(date +%Y%m%d-%H%M%S)"

curl -X PUT "http://localhost:9200/_snapshot/hcrepo/$SNAP?wait_for_completion=true"   -H 'Content-Type: application/json' -d '{
    "indices":"hc-patients",
    "ignore_unavailable":true,
    "include_global_state":false
}'
```

#### List snapshots
```
curl -s "http://localhost:9200/_snapshot/hcrepo/_all?pretty"
```

####  Get the snapshot id, from the list above, and use it in the next command

####  Restore a snapshot

```
SNAP="hcpatients-20250902-105333"   # or whatever name you used
curl -X POST "http://localhost:9200/_snapshot/hcrepo/$SNAP/_restore?wait_for_completion=true" \
  -H 'Content-Type: application/json' -d '{
    "indices": "hc-patients",
    "include_global_state": false,
    "rename_pattern": "hc-patients",
    "rename_replacement": "hc-patients-copy",
    "index_settings": { "index.number_of_replicas": 0 }
}'
```

#### Verify the restore:

```

curl -s "http://localhost:9200/hc-patients-copy/_count?pretty"
curl -s "http://localhost:9200/hc-patients-copy/_search?q=*&size=1&pretty"

```
