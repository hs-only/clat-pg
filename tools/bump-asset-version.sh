#!/bin/sh
# Run before every deploy. Gives every CSS/JS reference in index.html a fresh ?v= stamp, so a browser that
# loads the new index.html always fetches the matching new files instead of mixing them with cached old ones
# (GitHub Pages lets browsers cache each file for 10 minutes).
set -e
cd "$(dirname "$0")/.."
v=$(date +%Y%m%d%H%M)
perl -pi -e "s/\?v=[0-9A-Za-z-]+\"/?v=$v\"/g" index.html
echo "Asset version set to $v ($(grep -c "?v=$v" index.html) references)"
