#!/bin/bash

# Script to download all external assets for local deployment
# Run this script from the shristi directory

echo "🚀 Starting asset download for local deployment..."

# Create directories for assets
mkdir -p fonts images

# ============================================
# GOOGLE FONTS - Manrope
# ============================================
echo "📥 Downloading Manrope fonts..."
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggqxSuXd.woff2" -o fonts/manrope-cyrillic-ext.woff2
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggOxSuXd.woff2" -o fonts/manrope-cyrillic.woff2
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggSxSuXd.woff2" -o fonts/manrope-greek.woff2
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggixSuXd.woff2" -o fonts/manrope-vietnamese.woff2
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggmxSuXd.woff2" -o fonts/manrope-latin-ext.woff2
curl -sL "https://fonts.gstatic.com/s/manrope/v20/xn7gYHE41ni1AdIRggexSg.woff2" -o fonts/manrope-latin.woff2

# ============================================
# GOOGLE FONTS - IBM Plex Mono
# ============================================
echo "📥 Downloading IBM Plex Mono fonts..."
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2Hdgv-s.woff2" -o fonts/ibm-plex-mono-italic-cyrillic-ext.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa0Xdgv-s.woff2" -o fonts/ibm-plex-mono-italic-cyrillic.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa2ndgv-s.woff2" -o fonts/ibm-plex-mono-italic-greek.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa23dgv-s.woff2" -o fonts/ibm-plex-mono-italic-vietnamese.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6pfjptAgt5VM-kVkqdyU8n1ioa1Xdg.woff2" -o fonts/ibm-plex-mono-italic-latin.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iIq129k.woff2" -o fonts/ibm-plex-mono-cyrillic-ext.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1isq129k.woff2" -o fonts/ibm-plex-mono-cyrillic.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iAq129k.woff2" -o fonts/ibm-plex-mono-greek.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1iEq129k.woff2" -o fonts/ibm-plex-mono-vietnamese.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F63fjptAgt5VM-kVkqdyU8n1i8q1w.woff2" -o fonts/ibm-plex-mono-latin.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl1FgtIU.woff2" -o fonts/ibm-plex-mono-medium-cyrillic-ext.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlRFgtIU.woff2" -o fonts/ibm-plex-mono-medium-cyrillic.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl9FgtIU.woff2" -o fonts/ibm-plex-mono-medium-greek.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwl5FgtIU.woff2" -o fonts/ibm-plex-mono-medium-vietnamese.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3twJwlBFgg.woff2" -o fonts/ibm-plex-mono-medium-latin.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl1FgtIU.woff2" -o fonts/ibm-plex-mono-semibold-cyrillic-ext.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlRFgtIU.woff2" -o fonts/ibm-plex-mono-semibold-cyrillic.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl9FgtIU.woff2" -o fonts/ibm-plex-mono-semibold-greek.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwl5FgtIU.woff2" -o fonts/ibm-plex-mono-semibold-vietnamese.woff2
curl -sL "https://fonts.gstatic.com/s/ibmplexmono/v20/-F6qfjptAgt5VM-kVkqdyU8n3vAOwlBFgg.woff2" -o fonts/ibm-plex-mono-semibold-latin.woff2

# ============================================
# FRAMER FONTS
# ============================================
echo "📥 Downloading Framer custom fonts..."
curl -sL "https://framerusercontent.com/assets/MlOKWgIuJnSh6sBA8Sb90W6Y.woff2" -o fonts/felt-tip-senior-regular.woff2
curl -sL "https://framerusercontent.com/assets/rTj1xxnpP5jTWpRxKrqvFUeAQ8.woff2" -o fonts/historia-sky-script.woff2
curl -sL "https://framerusercontent.com/assets/CBZdmdx8YDNDLH6l0lfT3UiM8.woff2" -o fonts/sf-pro-text-semibold.woff2
curl -sL "https://framerusercontent.com/assets/RTXMBr7EF33g9ZRDMgZWaxJFo.ttf" -o fonts/sf-pro-variable.ttf
curl -sL "https://framerusercontent.com/assets/5A3Ce6C9YYmCjpQx9M4inSaKU.woff2" -o fonts/inter-500-cyrillic-ext.woff2
curl -sL "https://framerusercontent.com/assets/Qx95Xyt0Ka3SGhinnbXIGpEIyP4.woff2" -o fonts/inter-500-cyrillic.woff2
curl -sL "https://framerusercontent.com/assets/6mJuEAguuIuMog10gGvH5d3cl8.woff2" -o fonts/inter-500-greek-ext.woff2
curl -sL "https://framerusercontent.com/assets/xYYWaj7wCU5zSQH0eXvSaS19wo.woff2" -o fonts/inter-500-greek.woff2
curl -sL "https://framerusercontent.com/assets/otTaNuNpVK4RbdlT7zDDdKvQBA.woff2" -o fonts/inter-500-latin-ext.woff2
curl -sL "https://framerusercontent.com/assets/UjlFhCnUjxhNfep4oYBPqnEssyo.woff2" -o fonts/inter-500-latin.woff2
curl -sL "https://framerusercontent.com/assets/DolVirEGb34pEXEp8t8FQBSK4.woff2" -o fonts/inter-500-vietnamese.woff2
curl -sL "https://framerusercontent.com/third-party-assets/fontshare/wf/WAVZNL4Z7TESTS4B4IIRZFODLSPP6FXA/E36Y7HT2GFM2VKF4G73CRBOSSERR73SW/33ZCUAC3GU2QVDMGY6EP3BNWHET5IUK4.woff2" -o fonts/jetbrains-mono-500.woff2
curl -sL "https://framerusercontent.com/third-party-assets/fontshare/wf/LAFFD4SDUCDVQEXFPDC7C53EQ4ZELWQI/PXCT3G6LO6ICM5I3NTYENYPWJAECAWDD/GHM6WVH6MILNYOOCXHXB5GTSGNTMGXZR.woff2" -o fonts/satoshi-700.woff2

# ============================================
# FAVICON IMAGES
# ============================================
echo "📥 Downloading favicon images..."
curl -sL "https://framerusercontent.com/images/e9wWiZ83DOREWks6j3964O8SU5M.png" -o images/favicon-light.png
curl -sL "https://framerusercontent.com/images/Juqmq5xz1vvLJTiS4Lb7DzX6TvA.png" -o images/favicon-dark.png
curl -sL "https://framerusercontent.com/images/EymWq1q7hfKo4pdk9jYG5M6MaQ.png" -o images/og-image.png

echo "✅ Fonts and icons downloaded!"
echo ""
echo "Now downloading images from HTML..."

# Extract and download all unique framerusercontent images
grep -oP 'https://framerusercontent\.com/images/[^"'\''>\s]+' index.html | sort -u | while read url; do
    # Extract filename from URL (remove query params)
    filename=$(echo "$url" | sed 's/.*\/\([^?]*\).*/\1/' | sed 's/[?&].*$//')
    if [ ! -f "images/$filename" ]; then
        echo "  Downloading: $filename"
        curl -sL "$url" -o "images/$filename"
    fi
done

echo ""
echo "✅ All assets downloaded!"
echo ""
echo "📝 Next step: Run the following command to update index.html with local paths:"
echo "   ./update-paths.sh"
