import os
import UnityPy

game_data_path = r"C:\Program Files (x86)\Steam\steamapps\common\The Farmer Was Replaced\TheFarmerWasReplaced_Data"

textures = []
for root, dirs, files in os.walk(game_data_path):
    for f in files:
        if f.endswith(".assets"):
            file_path = os.path.join(root, f)
            print(f"Scanning {f}...")
            env = UnityPy.load(file_path)
            for obj in env.objects:
                if obj.type.name in ["Texture2D", "Sprite"]:
                    try:
                        data = obj.read()
                        textures.append((f, obj.type.name, data.name))
                    except Exception as e:
                        pass

print(f"Total textures/sprites found: {len(textures)}")
for src, typ, name in textures[:40]:
    print(f"[{src}] {typ}: {name}")
