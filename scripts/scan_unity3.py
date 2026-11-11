import os
import UnityPy

game_data_path = r"C:\Program Files (x86)\Steam\steamapps\common\The Farmer Was Replaced\TheFarmerWasReplaced_Data"

env = UnityPy.load(os.path.join(game_data_path, "resources.assets"))
sprites = []
for obj in env.objects:
    if obj.type.name in ["Sprite", "Texture2D"]:
        try:
            data = obj.read()
            sprites.append((obj.type.name, getattr(data, 'name', 'unnamed')))
        except Exception as e:
            sprites.append((obj.type.name, f"ERR: {e}"))

print(f"Total: {len(sprites)}")
for s in sprites[:30]:
    print(s)
