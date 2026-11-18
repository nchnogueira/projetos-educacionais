import os
import UnityPy

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
game_data_path = r"C:\Program Files (x86)\Steam\steamapps\common\The Farmer Was Replaced\TheFarmerWasReplaced_Data"
output_dir = os.path.join(PROJECT_DIR, "images", "game_assets")
os.makedirs(output_dir, exist_ok=True)

targets = [
    "resources.assets",
    "sharedassets0.assets"
]

extracted_count = 0
catalog = []

for target_file in targets:
    fpath = os.path.join(game_data_path, target_file)
    if not os.path.exists(fpath):
        continue
    print(f"Lendo {target_file}...")
    env = UnityPy.load(fpath)
    for obj in env.objects:
        if obj.type.name in ["Texture2D", "Sprite"]:
            try:
                data = obj.read()
                name = getattr(data, 'name', '') or getattr(data, 'm_Name', '')
                if not name:
                    name = f"asset_{obj.path_id}"
                
                # Filtrar fontes pesadas ou atlases gigantes irrelevantes
                if "Atlas" in name or "Font" in name:
                    continue
                
                if hasattr(data, 'image') and data.image:
                    img = data.image
                    # Evitar texturas 1x1 ou vazias
                    if img.width > 4 and img.height > 4:
                        clean_name = "".join(c for c in name if c.isalnum() or c in ('_', '-')).strip()
                        out_filename = f"{clean_name}.png"
                        out_path = os.path.join(output_dir, out_filename)
                        # Salvar imagem
                        img.save(out_path)
                        catalog.append((clean_name, img.width, img.height, target_file))
                        extracted_count += 1
            except Exception as e:
                pass

print(f"\nExtração concluída: {extracted_count} imagens salvas em {output_dir}")
for item in catalog[:40]:
    print(f"- {item[0]} ({item[1]}x{item[2]} px) de {item[3]}")
