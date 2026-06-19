from PIL import Image, ImageDraw
import os

def process_logo():
    src_path = 'assets/images/logo.png'
    dest_path = 'assets/images/logo_splash.png'
    
    if not os.path.exists(src_path):
        print(f"Error: {src_path} not found.")
        return
        
    img = Image.open(src_path)
    w, h = img.size
    
    # 1. Crop to a perfect square based on height (1024)
    size = min(w, h)
    left = (w - size) // 2
    top = (h - size) // 2
    right = left + size
    bottom = top + size
    
    cropped = img.crop((left, top, right, bottom))
    
    # 2. Make it a perfect circle by applying an alpha mask
    mask = Image.new('L', (size, size), 0)
    draw = ImageDraw.Draw(mask)
    draw.ellipse((0, 0, size, size), fill=255)
    
    circular_img = Image.new('RGBA', (size, size))
    circular_img.paste(cropped, (0, 0))
    circular_img.putalpha(mask)
    
    # 3. Create standard 1152x1152 canvas for splash screens (recommended size)
    canvas_size = 1152
    canvas = Image.new('RGBA', (canvas_size, canvas_size), (0, 0, 0, 0))
    
    # Resize the circle to 720px to sit safely inside the 768px circular viewport
    logo_display_size = 720
    resized_logo = circular_img.resize((logo_display_size, logo_display_size), Image.Resampling.LANCZOS)
    
    # Paste in center of canvas
    offset = (canvas_size - logo_display_size) // 2
    canvas.paste(resized_logo, (offset, offset), resized_logo)
    
    # Save the processed splash logo
    canvas.save(dest_path)
    print(f"Success! Generated padded circular splash logo at: {dest_path}")

if __name__ == "__main__":
    process_logo()
