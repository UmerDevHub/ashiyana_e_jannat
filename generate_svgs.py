import math
import os

SVG_DIR = "assets/images"
os.makedirs(SVG_DIR, exist_ok=True)

def write_svg(name, content):
    path = os.path.join(SVG_DIR, f"{name}.svg")
    with open(path, "w", encoding='utf-8') as f:
        f.write(content)
    print(f"MASTERPIECE RENDERED: {name}.svg")

# ==========================================
# 1. USER'S MASSIVE KAABA MASTERPIECE
# ==========================================
def gen_kaaba():
    lines = []
    def add(*args):
        for a in args:
            lines.append(a)

    add('''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 1200" width="1200" height="1200">
<defs>
<radialGradient id="skyBg" cx="50%" cy="40%" r="80%">
  <stop offset="0%"   stop-color="#0D1B3E"/>
  <stop offset="40%"  stop-color="#071028"/>
  <stop offset="100%" stop-color="#020810"/>
</radialGradient>
<radialGradient id="moonGlow" cx="50%" cy="50%" r="50%">
  <stop offset="0%"   stop-color="#FFFBE6"/>
  <stop offset="40%"  stop-color="#F5D060"/>
  <stop offset="70%"  stop-color="#C89B2A"/>
  <stop offset="100%" stop-color="#8A631B" stop-opacity="0"/>
</radialGradient>
<linearGradient id="goldMetal" x1="0%" y1="0%" x2="100%" y2="100%">
  <stop offset="0%"   stop-color="#5C3D0A"/>
  <stop offset="20%"  stop-color="#A8740F"/>
  <stop offset="38%"  stop-color="#D4AF37"/>
  <stop offset="50%"  stop-color="#FDF0A6"/>
  <stop offset="62%"  stop-color="#D4AF37"/>
  <stop offset="80%"  stop-color="#A8740F"/>
  <stop offset="100%" stop-color="#5C3D0A"/>
</linearGradient>
<linearGradient id="goldMetalV" x1="0%" y1="0%" x2="0%" y2="100%">
  <stop offset="0%"   stop-color="#FDF0A6"/>
  <stop offset="30%"  stop-color="#D4AF37"/>
  <stop offset="60%"  stop-color="#A8740F"/>
  <stop offset="100%" stop-color="#5C3D0A"/>
</linearGradient>
<linearGradient id="kaabaLeft" x1="0%" y1="0%" x2="100%" y2="0%">
  <stop offset="0%"   stop-color="#000000"/>
  <stop offset="100%" stop-color="#111111"/>
</linearGradient>
<linearGradient id="kaabaRight" x1="0%" y1="0%" x2="100%" y2="0%">
  <stop offset="0%"   stop-color="#0D0D0D"/>
  <stop offset="100%" stop-color="#050505"/>
</linearGradient>
<linearGradient id="doorGold" x1="0%" y1="0%" x2="0%" y2="100%">
  <stop offset="0%"   stop-color="#FDF0A6"/>
  <stop offset="25%"  stop-color="#D4AF37"/>
  <stop offset="50%"  stop-color="#C8941A"/>
  <stop offset="75%"  stop-color="#D4AF37"/>
  <stop offset="100%" stop-color="#8A631B"/>
</linearGradient>
<linearGradient id="marbleFloor" x1="0%" y1="0%" x2="100%" y2="100%">
  <stop offset="0%"   stop-color="#F0EEE8"/>
  <stop offset="50%"  stop-color="#E8E4DC"/>
  <stop offset="100%" stop-color="#D8D2C8"/>
</linearGradient>
<radialGradient id="glowCenter" cx="50%" cy="50%" r="50%">
  <stop offset="0%"   stop-color="#D4AF37" stop-opacity="0.4"/>
  <stop offset="100%" stop-color="#D4AF37" stop-opacity="0"/>
</radialGradient>
<radialGradient id="groundReflect" cx="50%" cy="20%" r="80%">
  <stop offset="0%"   stop-color="#F5F0E0" stop-opacity="0.15"/>
  <stop offset="100%" stop-color="#C8A020" stop-opacity="0"/>
</radialGradient>
<linearGradient id="pillarsGrad" x1="0%" y1="0%" x2="100%" y2="0%">
  <stop offset="0%"   stop-color="#E8E0CC"/>
  <stop offset="40%"  stop-color="#FFFFFF"/>
  <stop offset="100%" stop-color="#C0B89A"/>
</linearGradient>
<linearGradient id="archGrad" x1="0%" y1="0%" x2="0%" y2="100%">
  <stop offset="0%"   stop-color="#EDE8DC"/>
  <stop offset="100%" stop-color="#C4BCA8"/>
</linearGradient>
<radialGradient id="lampGlow" cx="50%" cy="50%" r="50%">
  <stop offset="0%"   stop-color="#FFE680" stop-opacity="0.9"/>
  <stop offset="60%"  stop-color="#D4A017" stop-opacity="0.4"/>
  <stop offset="100%" stop-color="#D4A017" stop-opacity="0"/>
</radialGradient>

</defs>
''')
    add('<g id="sky">')
    add('<rect width="1200" height="1200" fill="url(#skyBg)"/>')
    add('<rect x="0" y="750" width="1200" height="450" fill="url(#groundReflect)"/>')
    star_data = []
    for i in range(50):
        x = (i * 137 + 47) % 1200
        y = (i * 251 + 13) % 700
        r = ((i * 11) % 30) / 10.0 + 0.3
        op = 0.3 + ((i * 7) % 70) / 100.0
        if r > 2.5:
            star_data.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r*2:.1f}" fill="#FFFFFF" opacity="{op*0.3:.2f}" filter="url(#starTwinkle)"/>')
        star_data.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r:.1f}" fill="#FFFFFF" opacity="{op:.2f}"/>')
    add("".join(star_data))
    for i in range(5):
        nx = 100 + i * 200
        ny = 80 + (i * 73) % 200
        add(f'<ellipse cx="{nx}" cy="{ny}" rx="{60+i*20}" ry="{15+i*5}" fill="#4466AA" opacity="0.04" transform="rotate({i*30} {nx} {ny})"/>')
    add('</g>')

    add('<g id="moon_group">')
    add('<circle cx="960" cy="170" r="140" fill="url(#moonGlow)" filter="url(#moonFilter)" opacity="0.6"/>')
    add('<circle cx="960" cy="170" r="100" fill="url(#moonGlow)" opacity="0.3"/>')
    add('<circle cx="960" cy="170" r="85" fill="#FDF5C8" filter="url(#softGlow)"/>')
    add('<circle cx="960" cy="170" r="82" fill="url(#moonGlow)"/>')
    for cx2, cy2, cr, op in [(940,155,12,0.08),(975,185,8,0.06),(950,195,5,0.05),(985,150,6,0.07),(930,180,4,0.06)]:
        add(f'<circle cx="{cx2}" cy="{cy2}" r="{cr}" fill="#C8A020" opacity="{op}"/>')
    add('<circle cx="930" cy="155" r="78" fill="url(#skyBg)" opacity="0.75"/>')

    def star_points(cx2, cy2, outer, inner, pts, rot=0):
        coords = []
        for i in range(pts * 2):
            angle = math.radians(rot + i * 180 / pts)
            r2 = outer if i % 2 == 0 else inner
            coords.append(f"{cx2 + r2*math.cos(angle):.2f},{cy2 + r2*math.sin(angle):.2f}")
        return " ".join(coords)

    add(f'<polygon points="{star_points(1020, 145, 22, 9, 5, -90)}" fill="#FDF0A6" filter="url(#softGlow)" opacity="0.95"/>')
    add(f'<polygon points="{star_points(1020, 145, 18, 7, 5, -90)}" fill="#D4AF37"/>')
    add('</g>')

    add('<g id="skyline_bg" opacity="0.85">')
    minaret_positions = [80,180,280,920,1020,1120]
    for mx in minaret_positions:
        h = 280 + (mx % 80)
        add(f'<rect x="{mx-10}" y="{820-h}" width="20" height="{h}" fill="#0A1628" rx="2"/>')
        add(f'<ellipse cx="{mx}" cy="{820-h}" rx="14" ry="25" fill="#0A1628"/>')
        add(f'<polygon points="{mx},{820-h-35} {mx-6},{820-h-5} {mx+6},{820-h-5}" fill="#0A1628"/>')
        add(f'<rect x="{mx-16}" y="{820-h+50}" width="32" height="5" fill="#0D1E38" rx="1"/>')
        for wi in range(3):
            wy = 820 - h + 80 + wi * 50
            if wy < 820:
                add(f'<rect x="{mx-4}" y="{wy}" width="8" height="12" fill="#1A3050" rx="2"/>')
    add('</g>')

    add('<g id="mosque_bg" opacity="0.7">')
    dome_data = [(200,810,60,100),(1000,810,60,100),(600,800,90,120)]
    for dx, dy, dr, dh in dome_data:
        add(f'<ellipse cx="{dx}" cy="{dy}" rx="{dr}" ry="{dh//3}" fill="#0A1628"/>')
        add(f'<rect x="{dx-dr//2}" y="{dy}" width="{dr}" height="{dh//2}" fill="#0A1628"/>')
    add('</g>')

    add('<g id="mosque_complex">')
    add('<rect x="60" y="820" width="1080" height="360" fill="#EDE8DC" rx="4" filter="url(#marbleShadow)"/>')
    add('<rect x="60" y="820" width="1080" height="30"  fill="url(#goldMetal)" opacity="0.8"/>')
    add('<rect x="60" y="1150" width="1080" height="30" fill="url(#goldMetal)" opacity="0.6"/>')
    arch_count = 14
    arch_w = 75
    arch_gap = 4
    arch_start_x = 70
    for i in range(arch_count):
        ax = arch_start_x + i * (arch_w + arch_gap)
        ay = 850
        ah = 150
        add(f'<rect x="{ax}" y="{ay}" width="12" height="{ah}" fill="url(#pillarsGrad)"/>')
        add(f'<rect x="{ax+arch_w}" y="{ay}" width="12" height="{ah}" fill="url(#pillarsGrad)"/>')
        arch_cx = ax + arch_w//2 + 6
        arch_top = ay - 5
        add(f'<path d="M {ax+12} {ay+ah//2} Q {ax+12} {arch_top+20} {arch_cx} {arch_top} Q {ax+arch_w+6} {arch_top+20} {ax+arch_w} {ay+ah//2} L {ax+arch_w} {ay+ah} L {ax+12} {ay+ah} Z" fill="url(#archGrad)" opacity="0.9"/>')
    add('<rect x="60" y="960" width="1080" height="8" fill="url(#goldMetal)" opacity="0.5"/>')
    for i in range(arch_count):
        ax = arch_start_x + i * (arch_w + arch_gap)
        ay = 970
        ah = 120
        add(f'<rect x="{ax}" y="{ay}" width="10" height="{ah}" fill="url(#pillarsGrad)" opacity="0.9"/>')
        add(f'<rect x="{ax+arch_w}" y="{ay}" width="10" height="{ah}" fill="url(#pillarsGrad)" opacity="0.9"/>')
        arch_cx = ax + arch_w//2 + 5
        arch_top = ay - 5
        add(f'<path d="M {ax+10} {ay+ah//2} Q {ax+10} {arch_top+15} {arch_cx} {arch_top} Q {ax+arch_w+5} {arch_top+15} {ax+arch_w} {ay+ah//2} L {ax+arch_w} {ay+ah} L {ax+10} {ay+ah} Z" fill="url(#archGrad)" opacity="0.7"/>')
    for i in range(10):
        wx = 120 + i * 100
        wy = 1060
        add(f'<rect x="{wx}" y="{wy}" width="35" height="50" fill="#1A3050" rx="3" opacity="0.8"/>')
        add(f'<path d="M {wx} {wy} Q {wx+17} {wy-15} {wx+35} {wy}" fill="#1A3050" opacity="0.8"/>')
        add(f'<rect x="{wx+2}" y="{wy+2}" width="31" height="46" fill="none" stroke="url(#goldMetal)" stroke-width="1" rx="2" opacity="0.6"/>')
    add('</g>')

    add('<g id="minarets_fg">')
    def draw_minaret(bx, by, scale=1.0):
        s = scale
        w = int(45 * s)
        h = int(400 * s)
        taper = int(8*s)
        add(f'<path d="M {bx-w//2} {by+int(20*s)} L {bx-w//2+taper} {by-h} L {bx+w//2-taper} {by-h} L {bx+w//2} {by+int(20*s)} Z" fill="url(#pillarsGrad)"/>')
        for fi in range(5):
            fx = bx - w//2 + int(fi * w / 4)
            add(f'<line x1="{fx}" y1="{by+int(20*s)}" x2="{fx}" y2="{by-h}" stroke="#C0B89A" stroke-width="0.8" opacity="0.4"/>')
        for band_y in range(by-h+int(40*s), by, int(80*s)):
            frac = (by - band_y) / h
            bw_half = w//2 - taper*frac
            add(f'<rect x="{bx-int(bw_half)}" y="{band_y}" width="{int(bw_half*2)}" height="{int(5*s)}" fill="url(#goldMetal)" opacity="0.8"/>')
        for bfrac in [0.3, 0.55, 0.75]:
            bal_y = by - int(h * bfrac)
            bw2 = int((w//2 - taper*bfrac + 12) * s)
            add(f'<rect x="{bx-bw2}" y="{bal_y}" width="{bw2*2}" height="{int(6*s)}" fill="url(#goldMetal)" opacity="0.9"/>')
        pav_y = by - h
        pav_r = int(22*s)
        oct_pts = []
        for oi in range(8):
            angle = math.radians(oi*45 + 22.5)
            oct_pts.append(f"{bx+pav_r*math.cos(angle):.1f},{pav_y+pav_r*math.sin(angle):.1f}")
        add(f'<polygon points="{" ".join(oct_pts)}" fill="url(#pillarsGrad)" stroke="url(#goldMetal)" stroke-width="2"/>')
        dome_r = int(20*s)
        add(f'<ellipse cx="{bx}" cy="{pav_y-dome_r//2}" rx="{dome_r}" ry="{int(dome_r*0.6)}" fill="url(#pillarsGrad)"/>')
        sp_h = int(50*s)
        add(f'<path d="M {bx-int(5*s)} {pav_y-dome_r} L {bx} {pav_y-dome_r-sp_h} L {bx+int(5*s)} {pav_y-dome_r} Z" fill="url(#goldMetal)" filter="url(#softGlow)"/>')
        add(f'<circle cx="{bx}" cy="{pav_y-dome_r-sp_h}" r="{int(7*s)}" fill="url(#goldMetal)" filter="url(#softGlow)"/>')
    
    draw_minaret(160, 870, 1.0)
    draw_minaret(1040, 870, 1.0)
    draw_minaret(330, 880, 0.7)
    draw_minaret(870, 880, 0.7)
    add('</g>')

    add('<g id="mataf">')
    add('<path d="M 200 870 L 600 720 L 1000 870 L 600 1020 Z" fill="url(#marbleFloor)" filter="url(#marbleShadow)"/>')
    for r_grid in range(50, 350, 40):
        pts = []
        for angle in range(0, 361, 10):
            rad = math.radians(angle)
            ex = 600 + r_grid * math.cos(rad) * 0.65
            ey = 870 - r_grid * math.sin(rad) * 0.35 + r_grid * abs(math.cos(rad)) * 0.18
            pts.append(f"{ex:.1f},{ey:.1f}")
        add(f'<polyline points="{" ".join(pts)}" fill="none" stroke="#C8C0A8" stroke-width="0.5" opacity="0.4"/>')
    for angle in range(0, 360, 30):
        rad = math.radians(angle)
        ex = 600 + 300 * math.cos(rad) * 0.65
        ey = 870 - 300 * math.sin(rad) * 0.35 + 300 * abs(math.cos(rad)) * 0.18
        add(f'<line x1="600" y1="870" x2="{ex:.1f}" y2="{ey:.1f}" stroke="#C8C0A8" stroke-width="0.4" opacity="0.3"/>')
    add('</g>')

    add('<g id="kaaba" filter="url(#deepShadow)">')
    CX, CY = 600, 720
    KW = 155
    KH = 200
    KD = 100
    add(f'<ellipse cx="{CX}" cy="{CY+KH//2+15}" rx="{KW+20}" ry="{KD//3+10}" fill="#000000" opacity="0.5"/>')
    add(f'<path d="M {CX} {CY+KH//2} L {CX-KW} {CY+KH//2-KD//2} L {CX-KW} {CY-KH//2-KD//2} L {CX} {CY-KH//2} Z" fill="url(#kaabaLeft)"/>')
    add(f'<path d="M {CX} {CY+KH//2} L {CX+KW} {CY+KH//2-KD//2} L {CX+KW} {CY-KH//2-KD//2} L {CX} {CY-KH//2} Z" fill="url(#kaabaRight)"/>')
    add(f'<path d="M {CX} {CY-KH//2} L {CX-KW} {CY-KH//2-KD//2} L {CX} {CY-KH//2-KD} L {CX+KW} {CY-KH//2-KD//2} Z" fill="#050505"/>')
    
    band_h = 35
    band_ly1 = CY - KH//2 + KH//3
    band_ly2 = band_ly1 + band_h
    add(f'<path d="M {CX} {band_ly1} L {CX-KW} {band_ly1-KD//2} L {CX-KW} {band_ly2-KD//2} L {CX} {band_ly2} Z" fill="url(#goldMetal)"/>')
    band_ry1 = CY - KH//2 + KH//3
    band_ry2 = band_ry1 + band_h
    add(f'<path d="M {CX} {band_ry1} L {CX+KW} {band_ry1-KD//2} L {CX+KW} {band_ry2-KD//2} L {CX} {band_ry2} Z" fill="url(#goldMetal)" opacity="0.85"/>')

    DX = CX + KW * 0.35
    DY = CY - KH//2 + 20
    dp_offset = KD//2 * 0.35
    door_w = 38
    door_h = 70
    add(f'<path d="M {DX:.1f} {DY-dp_offset:.1f} L {DX+door_w:.1f} {DY-dp_offset-door_w*0.18:.1f} L {DX+door_w:.1f} {DY+door_h-dp_offset-door_w*0.18:.1f} L {DX:.1f} {DY+door_h-dp_offset:.1f} Z" fill="url(#doorGold)" filter="url(#holyGlow)"/>')
    add('</g>')

    add('<g id="kaaba_glow">')
    add(f'<ellipse cx="{CX}" cy="{CY}" rx="250" ry="200" fill="url(#glowCenter)" opacity="0.5"/>')
    add('</g>')

    add('<g id="arabesque_frame">')
    add('<rect x="15" y="15" width="1170" height="1170" fill="none" stroke="url(#goldMetal)" stroke-width="6" rx="8"/>')
    add('<rect x="22" y="22" width="1156" height="1156" fill="none" stroke="url(#goldMetal)" stroke-width="1.5" rx="6" stroke-dasharray="8 4"/>')
    for csx, csy in [(60,60),(1140,60),(60,1140),(1140,1140)]:
        pts_8 = star_points(csx, csy, 30, 12, 8, 0)
        add(f'<polygon points="{pts_8}" fill="url(#goldMetal)" filter="url(#softGlow)" opacity="0.9"/>')
    add('</g>')
    
    # ── OVERLAY TO MAKE FLUTTER TEXT VISIBLE ABOVE IT ──
    # The app uses dark green text, so we need a LIGHT wash, not a dark one!
    add('<rect width="1200" height="1200" fill="#F4F0E6" opacity="0.85"/>')
    
    add('</svg>')
    
    write_svg("mosque_bg", "\n".join(lines))

# ==========================================
# 2. COMMON DEFS FOR THE REST OF THE ICONS
# ==========================================
COMMON_DEFS = """
  <linearGradient id="greenGrad" x1="0%" y1="0%" x2="100%" y2="100%">
    <stop offset="0%" stop-color="#2e8f5b"/>
    <stop offset="100%" stop-color="#154f2d"/>
  </linearGradient>
  <linearGradient id="goldGrad" x1="0%" y1="0%" x2="100%" y2="100%">
    <stop offset="0%" stop-color="#fff1c5"/>
    <stop offset="50%" stop-color="#f7d774"/>
    <stop offset="100%" stop-color="#b58210"/>
  </linearGradient>
  <linearGradient id="woodGrad" x1="0%" y1="0%" x2="100%" y2="100%">
    <stop offset="0%" stop-color="#c29062"/>
    <stop offset="100%" stop-color="#613b1b"/>
  </linearGradient>
  <linearGradient id="beigeGrad" x1="0%" y1="0%" x2="100%" y2="100%">
    <stop offset="0%" stop-color="#FAFAF7"/>
    <stop offset="100%" stop-color="#EAE5DB"/>
  </linearGradient>

"""

# ==========================================
# 3. HIGHLY IMPRESSIVE LOGO
# ==========================================
def gen_logo():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">']
    lines.append(f'<defs>{COMMON_DEFS}<clipPath id="logoClip"><rect width="400" height="400" rx="90"/></clipPath></defs>')
    lines.append('<g clip-path="url(#logoClip)">')
    lines.append('<rect width="400" height="400" fill="url(#greenGrad)"/>')
    
    # 100x100 grid of geometric stars for the background
    for x in range(-50, 450, 40):
        for y in range(-50, 450, 40):
            lines.append(f'<path d="M{x+20},{y} L{x+40},{y+20} L{x+20},{y+40} L{x},{y+20} Z" fill="#154f2d" fill-opacity="0.4"/>')
            lines.append(f'<circle cx="{x+20}" cy="{y+20}" r="4" fill="#b58210" fill-opacity="0.3"/>')
            lines.append(f'<circle cx="{x+40}" cy="{y+40}" r="2" fill="#fff1c5" fill-opacity="0.2"/>')

    # Massive Golden Crescent
    lines.append('<path d="M 230,50 A 140,140 0 1,0 340,300 A 160,160 0 1,1 230,50 Z" fill="url(#goldGrad)" filter="url(#premiumShadow)"/>')
    lines.append('<path d="M 235,58 A 132,132 0 1,0 332,292 A 152,152 0 1,1 235,58 Z" fill="#fff1c5" fill-opacity="0.4"/>')
    
    # Giant 8-Point Star
    lines.append('<g transform="translate(200, 130) scale(2.0)" filter="url(#softGlow)">')
    lines.append('<path d="M25,0 L33,17 L50,25 L33,33 L25,50 L17,33 L0,25 L17,17 Z" fill="url(#goldGrad)"/>')
    lines.append('<path d="M25,0 L33,17 L50,25 L33,33 L25,50 L17,33 L0,25 L17,17 Z" fill="url(#goldGrad)" transform="rotate(45 25 25)"/>')
    lines.append('<circle cx="25" cy="25" r="10" fill="#ffffff"/>')
    lines.append('<circle cx="25" cy="25" r="5" fill="url(#goldGrad)"/>')
    lines.append('</g>')
    lines.append('</g></svg>')
    write_svg("logo", "\n".join(lines))

# ==========================================
# 4. HIGHLY IMPRESSIVE QURAN (100 PAGES)
# ==========================================
def gen_quran():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><defs>{COMMON_DEFS}</defs>']
    
    # Wooden Rehal with intricate lines
    lines.append('<path d="M30,330 L170,230 L200,280 L60,380 Z" fill="url(#woodGrad)" filter="url(#premiumShadow)"/>')
    lines.append('<path d="M370,330 L230,230 L200,280 L340,380 Z" fill="url(#woodGrad)" filter="url(#premiumShadow)"/>')
    for i in range(10):
        lines.append(f'<line x1="{45+i*10}" y1="{345-i*8}" x2="{175+i*2}" y2="{255-i*2}" stroke="#613b1b" stroke-width="2" opacity="0.5"/>')
    
    # Rich Leather Cover
    lines.append('<path d="M200,290 Q120,310 30,240 L70,90 Q130,130 200,110 Q270,130 330,90 L370,240 Q280,310 200,290 Z" fill="url(#greenGrad)" filter="url(#premiumShadow)"/>')
    
    # Generate 80 intricate pages
    for i in range(40):
        shade = "#ffffff" if i%2==0 else "#f8f9fa"
        lines.append(f'<path d="M200,{260-i} Q{130-i},{280-i} {60+i},{230-i} L{90+i},{120-i} Q{140-i},{150-i} 200,{130-i} Z" fill="{shade}" stroke="#e9ecef" stroke-width="0.5"/>')
        lines.append(f'<path d="M200,{260-i} Q{270+i},{280-i} {340-i},{230-i} L{310-i},{120-i} Q{260+i},{150-i} 200,{130-i} Z" fill="{shade}" stroke="#e9ecef" stroke-width="0.5"/>')
    
    # Glowing Bookmark Ribbon
    lines.append('<path d="M200,110 L170,350 L200,370 L230,350 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/>')
    
    # Intricate Calligraphy lines
    for i in range(8):
        y = 150 + i * 12
        lines.append(f'<line x1="{100+i*2}" y1="{y}" x2="{170-i*2}" y2="{y+8}" stroke="url(#goldGrad)" stroke-width="3" stroke-linecap="round"/>')
        lines.append(f'<line x1="{300-i*2}" y1="{y}" x2="{230+i*2}" y2="{y+8}" stroke="url(#goldGrad)" stroke-width="3" stroke-linecap="round"/>')

    lines.append('</svg>')
    write_svg("quran", "\n".join(lines))

# ==========================================
# 5. HIGHLY IMPRESSIVE TASBIH (99 BEADS)
# ==========================================
def gen_tasbih():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><defs>{COMMON_DEFS}</defs>']
    
    # Thread
    lines.append('<ellipse cx="200" cy="170" rx="150" ry="130" fill="none" stroke="#b58210" stroke-width="4"/>')
    
    # 99 beads
    n = 99
    cx, cy, rx, ry = 200, 170, 150, 130
    for i in range(n):
        ang = math.radians(-90 + i * (360/n))
        bx = cx + rx*math.cos(ang)
        by = cy + ry*math.sin(ang)
        lines.append(f'<circle cx="{bx:.1f}" cy="{by:.1f}" r="12" fill="#154f2d" filter="url(#premiumShadow)"/>')
        lines.append(f'<circle cx="{bx:.1f}" cy="{by:.1f}" r="11" fill="url(#greenGrad)"/>')
        lines.append(f'<circle cx="{bx-3:.1f}" cy="{by-3:.1f}" r="4" fill="#ffffff" fill-opacity="0.7"/>')
        lines.append(f'<circle cx="{bx+4:.1f}" cy="{by+4:.1f}" r="2" fill="#fff1c5" fill-opacity="0.4"/>')

    # Massive Tassel
    lines.append('<path d="M176,296 L224,296 L212,360 L188,360 Z" fill="url(#goldGrad)" filter="url(#premiumShadow)"/>')
    lines.append('<g filter="url(#premiumShadow)">')
    lines.append('<path d="M188,360 L160,430 L240,430 L212,360 Z" fill="url(#greenGrad)"/>')
    for i in range(20):
        tx = 160 + i * 4
        lines.append(f'<line x1="{tx}" y1="430" x2="{tx+math.sin(i)*5}" y2="470" stroke="url(#goldGrad)" stroke-width="2" stroke-linecap="round"/>')
    lines.append('</g>')
    lines.append('</svg>')
    write_svg("tasbih", "\n".join(lines))

# ==========================================
# 6. HIGHLY IMPRESSIVE PRAYERS ICON
# ==========================================
def gen_prayers():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><defs>{COMMON_DEFS}</defs>']
    lines.append('<circle cx="200" cy="200" r="180" fill="url(#greenGrad)" filter="url(#premiumShadow)"/>')
    
    # 50 glowing light rays
    for i in range(50):
        ang = math.radians(i * (360/50))
        x2 = 200 + 160 * math.cos(ang)
        y2 = 200 + 160 * math.sin(ang)
        lines.append(f'<line x1="200" y1="200" x2="{x2}" y2="{y2}" stroke="#ffffff" stroke-width="2" opacity="0.15" filter="url(#softGlow)"/>')

    # Detailed Hands
    lines.append('<path d="M140,360 Q120,240 80,160 C60,120 100,100 140,140 Q180,180 192,220 L192,360 Z" fill="url(#goldGrad)" filter="url(#premiumShadow)"/>')
    lines.append('<path d="M260,360 Q280,240 320,160 C340,120 300,100 260,140 Q220,180 208,220 L208,360 Z" fill="url(#goldGrad)" filter="url(#premiumShadow)"/>')
    
    # Fingers
    for i in range(4):
        lines.append(f'<path d="M{100+i*20},{160+i*10} Q{120+i*20},{200+i*10} {140+i*15},{220+i*10}" stroke="#b58210" stroke-width="6" stroke-linecap="round"/>')
        lines.append(f'<path d="M{300-i*20},{160+i*10} Q{280-i*20},{200+i*10} {260-i*15},{220+i*10}" stroke="#b58210" stroke-width="6" stroke-linecap="round"/>')
    
    lines.append('</svg>')
    write_svg("prayers_icon", "\n".join(lines))

# ==========================================
# 7. HIGHLY IMPRESSIVE PARENTS
# ==========================================
def gen_parents():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><defs>{COMMON_DEFS}</defs>']
    lines.append('<circle cx="200" cy="200" r="180" fill="url(#greenGrad)" filter="url(#premiumShadow)"/>')
    
    # Multi-layered glowing heart
    for i in range(5, 0, -1):
        lines.append(f'<circle cx="200" cy="180" r="{i*25}" fill="url(#goldGrad)" filter="url(#softGlow)" opacity="0.2"/>')
    
    lines.append('<path d="M200,280 C200,280 40,200 40,120 C40,66 93,40 146,80 C200,40 253,66 360,120 C360,200 200,280 200,280 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/>')
    lines.append('<path d="M200,260 C200,260 80,180 80,120 C80,80 110,60 146,90 C180,60 220,80 320,120 C320,180 200,260 200,260 Z" fill="#fff1c5"/>')
    
    # Wrapping hands
    lines.append('<path d="M40,320 Q120,380 200,320 Q280,380 360,320 Q380,280 340,240 Q280,290 200,260 Q120,290 60,240 Q20,280 40,320 Z" fill="url(#woodGrad)" filter="url(#premiumShadow)"/>')
    lines.append('</svg>')
    write_svg("parents", "\n".join(lines))

# ==========================================
# 8. HIGHLY IMPRESSIVE GIFT
# ==========================================
def gen_gift():
    lines = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><defs>{COMMON_DEFS}</defs>']
    lines.append('<circle cx="200" cy="200" r="180" fill="url(#greenGrad)" filter="url(#premiumShadow)"/>')
    
    # 3D Box
    lines.append('<rect x="80" y="200" width="240" height="150" rx="15" fill="url(#woodGrad)" filter="url(#premiumShadow)"/>')
    lines.append('<rect x="60" y="140" width="280" height="60" rx="10" fill="url(#woodGrad)" filter="url(#premiumShadow)"/>')
    
    # Wrapping ribbon with 3D folds
    lines.append('<rect x="170" y="140" width="60" height="210" fill="url(#goldGrad)" filter="url(#softGlow)"/>')
    lines.append('<rect x="60" y="160" width="280" height="20" fill="url(#goldGrad)"/>')
    
    # Insanely complex bow
    for i in range(15):
        lines.append(f'<ellipse cx="{140+i*2}" cy="{120+i}" rx="{50-i*2}" ry="{30-i}" fill="none" stroke="url(#goldGrad)" stroke-width="4" transform="rotate(-30 140 120)"/>')
        lines.append(f'<ellipse cx="{260-i*2}" cy="{120+i}" rx="{50-i*2}" ry="{30-i}" fill="none" stroke="url(#goldGrad)" stroke-width="4" transform="rotate(30 260 120)"/>')
    lines.append('<circle cx="200" cy="140" r="25" fill="url(#goldGrad)" filter="url(#softGlow)"/>')
    lines.append('</svg>')
    write_svg("gift", "\n".join(lines))

# ==========================================
# 9. NAVIGATION ICONS & BADGES (Clean Vector Mode)
# ==========================================
def gen_nav_badges():
    nav_home = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><defs>{COMMON_DEFS}</defs><path d="M12 3L2 12h3v8h5v-6h4v6h5v-8h3L12 3z" fill="url(#greenGrad)" filter="url(#premiumShadow)"/><path d="M12 5.5L5 11.5v7h3v-6h8v6h3v-7L12 5.5z" fill="#154f2d"/><rect x="11" y="14" width="2" height="4" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("nav_home", nav_home)
    nav_journal = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><defs>{COMMON_DEFS}</defs><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 14H6v-2h6v2zm4-4H6v-2h10v2zm0-4H6V7h10v2z" fill="url(#greenGrad)" filter="url(#premiumShadow)"/><path d="M17 5v8l-2.5-1.5L12 13V5h5z" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("nav_journal", nav_journal)
    nav_analytics = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><defs>{COMMON_DEFS}</defs><rect x="4" y="14" width="4" height="6" rx="1" fill="url(#greenGrad)" filter="url(#premiumShadow)"/><rect x="10" y="10" width="4" height="10" rx="1" fill="url(#greenGrad)" filter="url(#premiumShadow)"/><rect x="16" y="4" width="4" height="16" rx="1" fill="url(#goldGrad)" filter="url(#softGlow)"/><path d="M3 13l5-5 4 4 7-7" fill="none" stroke="url(#goldGrad)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" filter="url(#softGlow)"/></svg>'
    write_svg("nav_analytics", nav_analytics)
    nav_history = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><defs>{COMMON_DEFS}</defs><path d="M13 3c-4.97 0-9 4.03-9 9H1l3.89 3.89.07.14L9 12H6c0-3.87 3.13-7 7-7s7 3.13 7 7-3.13 7-7 7c-1.93 0-3.68-.79-4.94-2.06l-1.42 1.42C8.27 19.99 10.51 21 13 21c4.97 0 9-4.03 9-9s-4.03-9-9-9z" fill="url(#greenGrad)" filter="url(#premiumShadow)"/><path d="M12 8v5l4.25 2.52.75-1.23-3.5-2.07V8h-1.5z" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("nav_history", nav_history)
    badge_prayers = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs>{COMMON_DEFS}</defs><circle cx="50" cy="50" r="45" fill="url(#beigeGrad)" filter="url(#premiumShadow)"/><path d="M40,80 Q40,40 30,20 Q20,10 40,20 Q50,25 50,40" fill="none" stroke="url(#greenGrad)" stroke-width="8" stroke-linecap="round"/><path d="M60,80 Q60,40 70,20 Q80,10 60,20 Q50,25 50,40" fill="none" stroke="url(#greenGrad)" stroke-width="8" stroke-linecap="round"/><circle cx="50" cy="20" r="8" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("badge_prayers", badge_prayers)
    badge_quran = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs>{COMMON_DEFS}</defs><circle cx="50" cy="50" r="45" fill="url(#beigeGrad)" filter="url(#premiumShadow)"/><path d="M50,75 Q30,85 15,65 L25,30 Q40,45 50,35 Q60,45 75,30 L85,65 Q70,85 50,75 Z" fill="url(#greenGrad)"/><path d="M50,70 Q35,80 20,60 L30,35 Q40,45 50,40" fill="none" stroke="#ffffff" stroke-width="4" stroke-linecap="round"/><path d="M50,70 Q65,80 80,60 L70,35 Q60,45 50,40" fill="none" stroke="#ffffff" stroke-width="4" stroke-linecap="round"/><rect x="47" y="20" width="6" height="60" rx="3" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("badge_quran", badge_quran)
    badge_darood = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs>{COMMON_DEFS}</defs><circle cx="50" cy="50" r="45" fill="url(#beigeGrad)" filter="url(#premiumShadow)"/><circle cx="50" cy="45" r="25" fill="none" stroke="url(#greenGrad)" stroke-width="8" stroke-dasharray="8,8"/><path d="M45,70 L55,70 L50,90 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/><circle cx="50" cy="15" r="6" fill="url(#goldGrad)"/></svg>'
    write_svg("badge_darood", badge_darood)
    badge_service = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs>{COMMON_DEFS}</defs><circle cx="50" cy="50" r="45" fill="url(#beigeGrad)" filter="url(#premiumShadow)"/><path d="M50,85 C50,85 20,60 20,35 C20,20 35,15 45,25 C50,30 50,30 50,30 C50,30 50,30 55,25 C65,15 80,20 80,35 C80,60 50,85 50,85 Z" fill="url(#greenGrad)"/><path d="M50,75 C50,75 30,55 30,35 C30,25 40,20 45,25 C50,30 50,30 50,30 C50,30 50,30 55,25 C60,20 70,25 70,35 C70,55 50,75 50,75 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("badge_service", badge_service)
    badge_deed = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs>{COMMON_DEFS}</defs><circle cx="50" cy="50" r="45" fill="url(#beigeGrad)" filter="url(#premiumShadow)"/><rect x="30" y="45" width="40" height="35" rx="5" fill="url(#greenGrad)"/><rect x="25" y="35" width="50" height="15" rx="3" fill="url(#greenGrad)"/><rect x="46" y="35" width="8" height="45" fill="url(#goldGrad)"/><path d="M50,35 C50,35 30,15 40,25 C50,30 50,35 50,35 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/><path d="M50,35 C50,35 70,15 60,25 C50,30 50,35 50,35 Z" fill="url(#goldGrad)" filter="url(#softGlow)"/></svg>'
    write_svg("badge_deed", badge_deed)

if __name__ == "__main__":
    print("Generating Highly Impressive SVGs...")
    gen_kaaba()
    gen_quran()
    gen_tasbih()
    gen_prayers()
    gen_parents()
    gen_gift()
    gen_logo()
    gen_nav_badges()
    print("ALL SVGS GENERATED SUCCESSFULLY!")
