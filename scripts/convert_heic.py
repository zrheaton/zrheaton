"""Convert HEIC photos to JPEG copies. Install with pip install Pillow pillow-heif."""
from pathlib import Path
from PIL import Image, ImageOps
import pillow_heif

pillow_heif.register_heif_opener()


def convert_heic_to_jpeg(input_folder, output_folder):
    source = Path(input_folder)
    destination = Path(output_folder)
    if not source.is_dir():
        raise NotADirectoryError(source)
    destination.mkdir(parents=True, exist_ok=True)

    for path in source.iterdir():
        if not path.is_file() or path.suffix.lower() != ".heic":
            continue
        target = destination / (path.stem + ".jpeg")
        try:
            with Image.open(path) as image:
                rgb = ImageOps.exif_transpose(image).convert("RGB")
                with target.open("xb") as output:
                    try:
                        rgb.save(output, "JPEG", quality=90)
                    except Exception:
                        output.close()
                        target.unlink()
                        raise
            print(f"Converted {path.name} to {target}")
        except FileExistsError:
            print(f"Skipped existing file {target}")
        except (OSError, ValueError) as error:
            print(f"Could not convert {path.name}: {error}")


if __name__ == "__main__":
    input_folder = input("Folder containing HEIC images: ")
    output_folder = input("Folder for JPEG copies: ")
    convert_heic_to_jpeg(input_folder, output_folder)
