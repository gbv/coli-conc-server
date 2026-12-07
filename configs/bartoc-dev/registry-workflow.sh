#!/bin/sh

cd /usr/src/app/bartoc || exit 1

# Each step processes as many registries as possible, even if some fail.
# Run all three so successful harvests still reach the daily report.
node bin/registry-harvest.js
harvest_status=$?
node bin/registry-reconcile.js
reconcile_status=$?
node bin/registry-report.js
report_status=$?

if [ "$harvest_status" -ne 0 ] || [ "$reconcile_status" -ne 0 ] || [ "$report_status" -ne 0 ]; then
  printf 'Registry workflow incomplete: harvest=%s reconcile=%s report=%s\n' \
    "$harvest_status" "$reconcile_status" "$report_status" >&2
  exit 1
fi

echo 'Registry workflow completed.'
