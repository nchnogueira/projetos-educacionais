import os
import UnityPy

game_data_path = r"C:\Program Files (x86)\Steam\steamapps\common\The Farmer Was Replaced\TheFarmerWasReplaced_Data"

types = set()
for root, dirs, files in os.walk(game_data_path):
    for f in files:
        if f.endswith(".assets"):
            file_path = os.path.join(root, f)
            env = UnityPy.load(file_path)
            for obj in env.objects:
                types.add(obj.type.name)

print("Found types:", types)
