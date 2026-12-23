#!/bin/sh
# Tell Bing and the other IndexNow search engines that the site changed. Google does not use IndexNow.
# Run after `npm run deploy`, once the new version is live.
set -e
host=shabbirhussain7.github.io
key=1179d9510075525859a305931aea5a6a # public by design: it matches public/1179d9510075525859a305931aea5a6a.txt
urls=$(curl -fsS "https://$host/sitemap.xml" | grep -o '<loc>[^<]*</loc>' | sed 's/<[^>]*>//g' | grep "^https://$host/" | sort -u)
list=$(printf '%s\n' "$urls" | sed 's/.*/"&"/' | paste -sd, -)
curl -fsS -o /dev/null -w 'IndexNow: HTTP %{http_code}\n' -H 'Content-Type: application/json; charset=utf-8' \
  -d "{\"host\":\"$host\",\"key\":\"$key\",\"urlList\":[$list]}" https://api.indexnow.org/indexnow
