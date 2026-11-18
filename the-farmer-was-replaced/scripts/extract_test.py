import os
import UnityPy

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
game_data_path = r"C:\Program Files (x86)\Steam\steamapps\common\The Farmer Was Replaced\TheFarmerWasReplaced_Data"
env = UnityPy.load(os.path.join(game_data_path, "resources.assets"))

out_dir = os.path.join(PROJECT_DIR, "images", "extracted_test")
os.makedirs(out_dir, exist_ok=True)

count = 0
for obj in env.objects:
    if obj.type.name in ["Texture2D", "Sprite"]:
        data = obj.read()
        name = getattr(data, 'name', '') or getattr(data, 'm_Name', '') or f"obj_{obj.path_id}"
        if hasattr(data, 'image') and data.image:
            img = data.image
            img.save(os.path.join(out_dir, f"{count}_{name}.png"))
            count += 1
            if count >= 15:
                break

print(f"Extracted {count} test images to {out_dir}")
