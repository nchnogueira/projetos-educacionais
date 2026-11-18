import os
import json
import urllib.request

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
output_dir = os.path.join(PROJECT_DIR, "images", "steam_badges")
os.makedirs(output_dir, exist_ok=True)

with open(os.path.join(PROJECT_DIR, "scripts", "steam_achievements.json"), "r", encoding="utf-8") as f:
    all_achievements = json.load(f)

# Conquistas prioritárias no escopo da oficina
target_apis = [
    "RUN_YOUR_FIRST_CODE",      # Hello World
    "CAUSE_A_RUNTIME_ERROR",    # Error
    "INFINITE_LOOP",            # Infinite Loop
    "PLANT_BUSH",               # Bushes
    "HAY_FARMER",               # Hay Farmer
    "PLANT_CARROTS",            # Carrots
    "CARROT_FARMER",            # Carrot Farmer
    "PLANT_TREE",               # Trees
    "WOOD_FARMER",              # Wood Farmer
    "PLANT_PUMPKIN",            # Pumpkins
    "PUMPKIN_FARMER",           # Pumpkin Farmer
    "PET_THE_PIGGY",            # Feels Good
    "DO_A_FLIP",                # Acrobat
    "EQUIP_A_NEW_HAT",          # Fashionable
    "EXPAND",                   # Expand
]

saved = []
for ach in all_achievements:
    api = ach['api_name']
    if api in target_apis:
        filename = f"{api.lower()}.jpg"
        out_path = os.path.join(output_dir, filename)
        try:
            req = urllib.request.Request(ach['icon_url'], headers={'User-Agent': 'Mozilla/5.0'})
            with urllib.request.urlopen(req) as resp, open(out_path, 'wb') as out_f:
                out_f.write(resp.read())
            saved.append((api, ach['name'], filename))
            print(f"Salvo: {ach['name']} -> {filename}")
        except Exception as e:
            print(f"Erro ao baixar {api}: {e}")

print(f"\nTotal de badges baixados: {len(saved)}")
