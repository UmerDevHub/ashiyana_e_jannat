from PIL import Image
import os

path = 'assets/images/icon.png'

if not os.path.exists(path):
    print("Error: icon.png not found in assets/images/")
    exit(1)

# Open the image
img = Image.open(path)
width, height = img.size

# We want to crop out the outer golden frame that the AI drew.
# Based on the image, the frame is about 10-12% of the total width on each side.
# Let's crop a box from the exact center.
crop_margin = int(width * 0.12) # 12% margin

left = crop_margin
top = crop_margin
right = width - crop_margin
bottom = height - crop_margin

# Crop the center part
cropped_img = img.crop((left, top, right, bottom))

# Resize it back to the original size (1024x1024) to keep it high quality
final_img = cropped_img.resize((width, height), Image.Resampling.LANCZOS)

# Save it, replacing the old one
final_img.save(path)
print("✅ Success! The outer frame has been cropped out.")
print("Now run: flutter pub run flutter_launcher_icons")
