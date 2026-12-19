#!/bin/sh
# Prints the CSP hashes for the inline <script> and <style> blocks in index.html.
# Rerun after editing either block and paste the results into nginx.conf.
cd "$(dirname "$0")" || exit 1
python3 - <<'PY'
import re, hashlib, base64
s = open('index.html', encoding='utf-8').read()
for tag in ('script', 'style'):
    for body in re.findall(r'<%s>(.*?)</%s>' % (tag, tag), s, re.S):
        h = base64.b64encode(hashlib.sha256(body.encode('utf-8')).digest()).decode()
        print('%-6s sha256-%s' % (tag, h))
PY
