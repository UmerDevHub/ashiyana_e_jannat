import os
import re

svg_dir = 'assets/images'
for f in os.listdir(svg_dir):
    if f.endswith('.svg'):
        path = os.path.join(svg_dir, f)
        with open(path, 'r', encoding='utf-8') as file:
            content = file.read()
        
        # 1. Remove all usage of filter attributes
        content = re.sub(r'\s*filter="url\([^)]+\)"', '', content)
        
        # 2. Completely remove any <filter>...</filter> definitions
        # The re.DOTALL flag ensures that .* matches newlines as well
        content = re.sub(r'<filter\b[^>]*>.*?</filter>', '', content, flags=re.DOTALL)
        
        with open(path, 'w', encoding='utf-8') as file:
            file.write(content)
        print(f"Deep Cleaned {f}")
