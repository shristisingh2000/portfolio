#!/bin/bash

# Script to update index.html with local paths
# Run this AFTER download-assets.sh

echo "🔄 Updating index.html with local paths..."

# Backup original
cp index.html index.html.backup

# ============================================
# UPDATE GOOGLE FONTS - Manrope
# ============================================
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggqxSuXd.woff2)|url(fonts/manrope-cyrillic-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggOxSuXd.woff2)|url(fonts/manrope-cyrillic.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggSxSuXd.woff2)|url(fonts/manrope-greek.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggixSuXd.woff2)|url(fonts/manrope-vietnamese.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggmxSuXd.woff2)|url(fonts/manrope-latin-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggexSg.woff2)|url(fonts/manrope-latin.woff2)|g' index.html

# ============================================
# UPDATE GOOGLE FONTS - IBM Plex Mono Italic
# ============================================
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2Hdgv-s.woff2)|url(fonts/ibm-plex-mono-italic-cyrillic-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa0Xdgv-s.woff2)|url(fonts/ibm-plex-mono-italic-cyrillic.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2ndgv-s.woff2)|url(fonts/ibm-plex-mono-italic-greek.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa23dgv-s.woff2)|url(fonts/ibm-plex-mono-italic-vietnamese.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa1Xdg.woff2)|url(fonts/ibm-plex-mono-italic-latin.woff2)|g' index.html

# IBM Plex Mono Regular
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iIq129k.woff2)|url(fonts/ibm-plex-mono-cyrillic-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1isq129k.woff2)|url(fonts/ibm-plex-mono-cyrillic.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iAq129k.woff2)|url(fonts/ibm-plex-mono-greek.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iEq129k.woff2)|url(fonts/ibm-plex-mono-vietnamese.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1i8q1w.woff2)|url(fonts/ibm-plex-mono-latin.woff2)|g' index.html

# IBM Plex Mono Medium
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl1FgtIU.woff2)|url(fonts/ibm-plex-mono-medium-cyrillic-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlRFgtIU.woff2)|url(fonts/ibm-plex-mono-medium-cyrillic.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl9FgtIU.woff2)|url(fonts/ibm-plex-mono-medium-greek.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl5FgtIU.woff2)|url(fonts/ibm-plex-mono-medium-vietnamese.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlBFgg.woff2)|url(fonts/ibm-plex-mono-medium-latin.woff2)|g' index.html

# IBM Plex Mono Semibold
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl1FgtIU.woff2)|url(fonts/ibm-plex-mono-semibold-cyrillic-ext.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlRFgtIU.woff2)|url(fonts/ibm-plex-mono-semibold-cyrillic.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl9FgtIU.woff2)|url(fonts/ibm-plex-mono-semibold-greek.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl5FgtIU.woff2)|url(fonts/ibm-plex-mono-semibold-vietnamese.woff2)|g' index.html
sed -i '' 's|url(https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlBFgg.woff2)|url(fonts/ibm-plex-mono-semibold-latin.woff2)|g' index.html

# ============================================
# UPDATE FRAMER FONTS
# ============================================
sed -i '' 's|url("https://framerusercontent.com/assets/MlOKWgIuJnSh6sBA8Sb90W6Y.woff2")|url("fonts/felt-tip-senior-regular.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/rTj1xxnpP5jTWpRxKrqvFUeAQ8.woff2")|url("fonts/historia-sky-script.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/CBZdmdx8YDNDLH6l0lfT3UiM8.woff2")|url("fonts/sf-pro-text-semibold.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/RTXMBr7EF33g9ZRDMgZWaxJFo.ttf")|url("fonts/sf-pro-variable.ttf")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/5A3Ce6C9YYmCjpQx9M4inSaKU.woff2")|url("fonts/inter-500-cyrillic-ext.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/Qx95Xyt0Ka3SGhinnbXIGpEIyP4.woff2")|url("fonts/inter-500-cyrillic.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/6mJuEAguuIuMog10gGvH5d3cl8.woff2")|url("fonts/inter-500-greek-ext.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/xYYWaj7wCU5zSQH0eXvSaS19wo.woff2")|url("fonts/inter-500-greek.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/otTaNuNpVK4RbdlT7zDDdKvQBA.woff2")|url("fonts/inter-500-latin-ext.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/UjlFhCnUjxhNfep4oYBPqnEssyo.woff2")|url("fonts/inter-500-latin.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/assets/DolVirEGb34pEXEp8t8FQBSK4.woff2")|url("fonts/inter-500-vietnamese.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/third-party-assets/fontshare/wf/WAVZNL4Z7TESTS4B4IIRZFODLSPP6FXA/E36Y7HT2GFM2VKF4G73CRBOSSERR73SW/33ZCUAC3GU2QVDMGY6EP3BNWHET5IUK4.woff2")|url("fonts/jetbrains-mono-500.woff2")|g' index.html
sed -i '' 's|url("https://framerusercontent.com/third-party-assets/fontshare/wf/LAFFD4SDUCDVQEXFPDC7C53EQ4ZELWQI/PXCT3G6LO6ICM5I3NTYENYPWJAECAWDD/GHM6WVH6MILNYOOCXHXB5GTSGNTMGXZR.woff2")|url("fonts/satoshi-700.woff2")|g' index.html

# ============================================
# UPDATE FAVICON IMAGES
# ============================================
sed -i '' 's|href="https://framerusercontent.com/images/e9wWiZ83DOREWks6j3964O8SU5M.png"|href="images/favicon-light.png"|g' index.html
sed -i '' 's|href="https://framerusercontent.com/images/Juqmq5xz1vvLJTiS4Lb7DzX6TvA.png"|href="images/favicon-dark.png"|g' index.html

# ============================================
# UPDATE ALL FRAMER IMAGES (content images)
# ============================================
echo "🖼️  Updating image paths..."

# Get all unique image filenames and update them
grep -oP 'https://framerusercontent\.com/images/[^"'\''>\s?]+' index.html | sort -u | while read url; do
    # Extract just the filename (the hash part before any query params)
    filename=$(echo "$url" | sed 's|https://framerusercontent.com/images/||' | sed 's/[?&].*$//')
    
    # Replace all occurrences of this image URL (with or without query params)
    # Using perl for better regex support
    perl -i -pe "s|https://framerusercontent\.com/images/${filename}[^\"'>\s]*|images/${filename}|g" index.html
done

# ============================================
# REMOVE ANALYTICS (optional - comment out if needed)
# ============================================
echo "🚫 Removing analytics scripts..."
# Remove Google Analytics
sed -i '' '/<script async src="https:\/\/www.googletagmanager.com\/gtag\/js/d' index.html
# Remove Framer analytics
sed -i '' '/<script async src="https:\/\/events.framer.com\/script/d' index.html

# Remove preconnect to fonts.gstatic.com (no longer needed)
sed -i '' '/<link href="https:\/\/fonts.gstatic.com" rel="preconnect"/d' index.html

# Remove the gtag configuration script
perl -i -0pe 's|<script>\s*window\.dataLayer.*?gtag\(.*?\);\s*<\/script>||gs' index.html

echo ""
echo "✅ index.html updated with local paths!"
echo "📁 Backup saved as index.html.backup"
echo ""
echo "📂 Your folder structure should now be:"
echo "   shristi/"
echo "   ├── index.html"
echo "   ├── index.html.backup"
echo "   ├── fonts/"
echo "   │   ├── manrope-*.woff2"
echo "   │   ├── ibm-plex-mono-*.woff2"
echo "   │   ├── felt-tip-senior-regular.woff2"
echo "   │   ├── historia-sky-script.woff2"
echo "   │   ├── sf-pro-*.woff2"
echo "   │   ├── inter-500-*.woff2"
echo "   │   ├── jetbrains-mono-500.woff2"
echo "   │   └── satoshi-700.woff2"
echo "   └── images/"
echo "       └── *.png (all your images)"
echo ""
echo "🎉 You can now deploy locally without internet!"
