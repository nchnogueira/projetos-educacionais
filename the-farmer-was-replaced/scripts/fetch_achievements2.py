import json
import os
import urllib.request
import re

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

url = "https://steamcommunity.com/stats/2060160/achievements/"
req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
html = urllib.request.urlopen(req).read().decode('utf-8', errors='ignore')

# Unescape json string embedded in html if needed
# Notice the escaped quotes: \"api_name\":\"RUN_YOUR_FIRST_CODE\"
pattern = r'\{\\"internal_key\\":\d+,\\"api_name\\":\\"(?P<api>[^"]+?)\\",\\"name\\":\\"(?P<name>[^"]+?)\\",\\"description\\":\\"(?P<desc>[^"]*?)\\",(?:.*?)\\"icon_achieved\\":\\"(?P<icon>[^"]+?)\\"'

achievements = []
for m in re.finditer(pattern, html):
    achievements.append({
        "api_name": m.group('api'),
        "name": m.group('name'),
        "desc": m.group('desc'),
        "icon_url": f"https://cdn.akamai.steamstatic.com/steamcommunity/public/images/apps/2060160/{m.group('icon')}"
    })

print(f"Total parsed: {len(achievements)}")
with open(os.path.join(PROJECT_DIR, "scripts", "steam_achievements.json"), "w", encoding="utf-8") as f:
    json.dump(achievements, f, indent=2, ensure_ascii=False)

for a in achievements[:15]:
    print(f"- {a['name']} ({a['api_name']}): {a['desc']}")
