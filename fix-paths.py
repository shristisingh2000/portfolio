#!/usr/bin/env python3
"""
Script to update index.html with local paths for offline deployment.
"""
import re

# Read the file
with open('index.html', 'r', encoding='utf-8') as f:
    content = f.read()

# ============================================
# FIX GOOGLE FONTS - Manrope
# ============================================
font_replacements = {
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggqxSuXd.woff2': 'fonts/manrope-cyrillic-ext.woff2',
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggOxSuXd.woff2': 'fonts/manrope-cyrillic.woff2',
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggSxSuXd.woff2': 'fonts/manrope-greek.woff2',
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggixSuXd.woff2': 'fonts/manrope-vietnamese.woff2',
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggmxSuXd.woff2': 'fonts/manrope-latin-ext.woff2',
    'https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggexSg.woff2': 'fonts/manrope-latin.woff2',
    
    # IBM Plex Mono Italic
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2Hdgv-s.woff2': 'fonts/ibm-plex-mono-italic-cyrillic-ext.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa0Xdgv-s.woff2': 'fonts/ibm-plex-mono-italic-cyrillic.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2ndgv-s.woff2': 'fonts/ibm-plex-mono-italic-greek.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa23dgv-s.woff2': 'fonts/ibm-plex-mono-italic-vietnamese.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa1Xdg.woff2': 'fonts/ibm-plex-mono-italic-latin.woff2',
    
    # IBM Plex Mono Regular
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iIq129k.woff2': 'fonts/ibm-plex-mono-cyrillic-ext.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1isq129k.woff2': 'fonts/ibm-plex-mono-cyrillic.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iAq129k.woff2': 'fonts/ibm-plex-mono-greek.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iEq129k.woff2': 'fonts/ibm-plex-mono-vietnamese.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1i8q1w.woff2': 'fonts/ibm-plex-mono-latin.woff2',
    
    # IBM Plex Mono Medium
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl1FgtIU.woff2': 'fonts/ibm-plex-mono-medium-cyrillic-ext.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlRFgtIU.woff2': 'fonts/ibm-plex-mono-medium-cyrillic.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl9FgtIU.woff2': 'fonts/ibm-plex-mono-medium-greek.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl5FgtIU.woff2': 'fonts/ibm-plex-mono-medium-vietnamese.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlBFgg.woff2': 'fonts/ibm-plex-mono-medium-latin.woff2',
    
    # IBM Plex Mono Semibold
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl1FgtIU.woff2': 'fonts/ibm-plex-mono-semibold-cyrillic-ext.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlRFgtIU.woff2': 'fonts/ibm-plex-mono-semibold-cyrillic.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl9FgtIU.woff2': 'fonts/ibm-plex-mono-semibold-greek.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl5FgtIU.woff2': 'fonts/ibm-plex-mono-semibold-vietnamese.woff2',
    'https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlBFgg.woff2': 'fonts/ibm-plex-mono-semibold-latin.woff2',
    
    # Framer custom fonts
    'https://framerusercontent.com/assets/MlOKWgIuJnSh6sBA8Sb90W6Y.woff2': 'fonts/felt-tip-senior-regular.woff2',
    'https://framerusercontent.com/assets/rTj1xxnpP5jTWpRxKrqvFUeAQ8.woff2': 'fonts/historia-sky-script.woff2',
    'https://framerusercontent.com/assets/CBZdmdx8YDNDLH6l0lfT3UiM8.woff2': 'fonts/sf-pro-text-semibold.woff2',
    'https://framerusercontent.com/assets/RTXMBr7EF33g9ZRDMgZWaxJFo.ttf': 'fonts/sf-pro-variable.ttf',
    'https://framerusercontent.com/assets/5A3Ce6C9YYmCjpQx9M4inSaKU.woff2': 'fonts/inter-500-cyrillic-ext.woff2',
    'https://framerusercontent.com/assets/Qx95Xyt0Ka3SGhinnbXIGpEIyP4.woff2': 'fonts/inter-500-cyrillic.woff2',
    'https://framerusercontent.com/assets/6mJuEAguuIuMog10gGvH5d3cl8.woff2': 'fonts/inter-500-greek-ext.woff2',
    'https://framerusercontent.com/assets/xYYWaj7wCU5zSQH0eXvSaS19wo.woff2': 'fonts/inter-500-greek.woff2',
    'https://framerusercontent.com/assets/otTaNuNpVK4RbdlT7zDDdKvQBA.woff2': 'fonts/inter-500-latin-ext.woff2',
    'https://framerusercontent.com/assets/UjlFhCnUjxhNfep4oYBPqnEssyo.woff2': 'fonts/inter-500-latin.woff2',
    'https://framerusercontent.com/assets/DolVirEGb34pEXEp8t8FQBSK4.woff2': 'fonts/inter-500-vietnamese.woff2',
    'https://framerusercontent.com/third-party-assets/fontshare/wf/WAVZNL4Z7TESTS4B4IIRZFODLSPP6FXA/E36Y7HT2GFM2VKF4G73CRBOSSERR73SW/33ZCUAC3GU2QVDMGY6EP3BNWHET5IUK4.woff2': 'fonts/jetbrains-mono-500.woff2',
    'https://framerusercontent.com/third-party-assets/fontshare/wf/LAFFD4SDUCDVQEXFPDC7C53EQ4ZELWQI/PXCT3G6LO6ICM5I3NTYENYPWJAECAWDD/GHM6WVH6MILNYOOCXHXB5GTSGNTMGXZR.woff2': 'fonts/satoshi-700.woff2',
}

# Replace fonts
for old, new in font_replacements.items():
    content = content.replace(old, new)

# ============================================
# FIX IMAGES - Replace URLs with query params
# ============================================
# Pattern to match framer image URLs with optional query params
# This handles both src="" and srcset="" attributes
image_pattern = r'https://framerusercontent\.com/images/([A-Za-z0-9_-]+\.png)(?:\?[^"\'>\s]*)?'

def replace_image(match):
    filename = match.group(1)
    return f'images/{filename}'

content = re.sub(image_pattern, replace_image, content)

# Also handle HTML-encoded query params (&amp;)
image_pattern_encoded = r'https://framerusercontent\.com/images/([A-Za-z0-9_-]+\.png)(?:\?[^"\'>\s]*)?'
content = re.sub(image_pattern_encoded, replace_image, content)

# ============================================
# FIX FAVICON LINKS
# ============================================
content = content.replace(
    'href="https://framerusercontent.com/images/e9wWiZ83DOREWks6j3964O8SU5M.png"',
    'href="images/e9wWiZ83DOREWks6j3964O8SU5M.png"'
)
content = content.replace(
    'href="https://framerusercontent.com/images/Juqmq5xz1vvLJTiS4Lb7DzX6TvA.png"',
    'href="images/Juqmq5xz1vvLJTiS4Lb7DzX6TvA.png"'
)

# ============================================
# FIX JS MODULES
# ============================================
js_replacements = {
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/react.CTegide-.mjs': 'js/react.CTegide-.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/rolldown-runtime.ao81ExY3.mjs': 'js/rolldown-runtime.ao81ExY3.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/framer.8E368JtN.mjs': 'js/framer.8E368JtN.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/motion.Bi9jhAEM.mjs': 'js/motion.Bi9jhAEM.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/jc5kce1VsMlCCGF7ii0d9dm8GrzhvBxVxuxJs4kf028.D_B9YEPq.mjs': 'js/jc5kce1VsMlCCGF7ii0d9dm8GrzhvBxVxuxJs4kf028.D_B9YEPq.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/shared-lib.CIhockM7.mjs': 'js/shared-lib.CIhockM7.mjs',
    'https://framerusercontent.com/sites/1Wyeyj3EflSEmpgnjpfley/script_main.BFkp_L1D.mjs': 'js/script_main.BFkp_L1D.mjs',
}

for old, new in js_replacements.items():
    content = content.replace(old, new)

# ============================================
# REMOVE UNNECESSARY EXTERNAL REFERENCES
# ============================================
# Remove Framer search index meta tags
content = re.sub(r'<meta name="framer-search-index"[^>]*>\n?', '', content)
content = re.sub(r'<meta name="framer-search-index-fallback"[^>]*>\n?', '', content)

# Remove Framer editor script
content = re.sub(r'<script>try\{if\(localStorage\.get\("__framer_force_showing_editorbar_since"\)\).*?</script>\n?', '', content, flags=re.DOTALL)

# Remove Google Analytics
content = re.sub(r'<script async src="https://www\.googletagmanager\.com/gtag/js[^"]*"></script>\n?', '', content)
content = re.sub(r'<script>\s*window\.dataLayer.*?gtag\([^)]*\);\s*</script>\n?', '', content, flags=re.DOTALL)

# Remove Framer analytics
content = re.sub(r'<script async src="https://events\.framer\.com/script[^"]*"></script>\n?', '', content)

# Write the updated file
with open('index.html', 'w', encoding='utf-8') as f:
    f.write(content)

print("✅ Paths updated successfully!")
print("")
print("Checking results:")

# Count remaining external URLs
framer_images = len(re.findall(r'framerusercontent\.com/images', content))
google_fonts = len(re.findall(r'fonts\.gstatic\.com', content))
local_images = len(re.findall(r'"images/', content))
local_fonts = len(re.findall(r'fonts/', content))
local_js = len(re.findall(r'"js/', content))

print(f"  - Remaining framer image URLs: {framer_images}")
print(f"  - Remaining Google font URLs: {google_fonts}")
print(f"  - Local image references: {local_images}")
print(f"  - Local font references: {local_fonts}")
print(f"  - Local JS references: {local_js}")
