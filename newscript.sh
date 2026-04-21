### VERSION 1

# # Ensure the Extensions directory exists
# mkdir -p "$(spicetify -path)/Extensions"

# # 1. Keyboard Shortcut & Shuffle+ (Built-in Spicetify)
# curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/Extensions/keyboardShortcut.js -o "$(spicetify -path)/Extensions/keyboardShortcut.js"
# curl -fsSL "https://raw.githubusercontent.com/spicetify/cli/main/Extensions/shuffle+.js" -o "$(spicetify -path)/Extensions/shuffle+.js"

# # 2. Spicy Lyrics (Spikerko)
# curl -fsSL https://raw.githubusercontent.com/Spikerko/spicy-lyrics/main/builds/spicy-lyrics.mjs -o "$(spicetify -path)/Extensions/spicy-lyrics.mjs"

# # 3. Full Album Date (huhridge)
# curl -fsSL https://raw.githubusercontent.com/huhridge/huh-spicetify-extensions/main/fullAlbumDate/fullAlbumDate.js -o "$(spicetify -path)/Extensions/fullAlbumDate.js"

# # 4. Volume Percentage (daksh2k)
# curl -fsSL https://raw.githubusercontent.com/daksh2k/Spicetify-stuff/master/volumePercentage/volumePercentage.js -o "$(spicetify -path)/Extensions/volumePercentage.js"

# # 5. Furigana Lyrics (Scott Duffey)
# curl -fsSL https://raw.githubusercontent.com/duffey/spicetify-furigana-lyrics/main/furigana-lyrics.js -o "$(spicetify -path)/Extensions/furigana-lyrics.js"

# # 6. [SLT] Spicy Lyric Translator (7xeh)
# curl -fsSL https://raw.githubusercontent.com/7xeh/SpicyLyricTranslator/main/spicy-lyrics-translator.js -o "$(spicetify -path)/Extensions/spicy-lyrics-translator.js"

# # Create Theme folder
# mkdir -p "$(spicetify -path)/Themes/SGlass"

# # Download the required theme files
# curl -fsSL https://raw.githubusercontent.com/sasukemc7/sglass-spicetify/main/color.ini -o "$(spicetify -path)/Themes/SGlass/color.ini"
# curl -fsSL https://raw.githubusercontent.com/sasukemc7/sglass-spicetify/main/user.css -o "$(spicetify -path)/Themes/SGlass/user.css"

# # Add extensions to config
# spicetify config extensions keyboardShortcut.js "shuffle+.js" spicy-lyrics.mjs fullAlbumDate.js volumePercentage.js furigana-lyrics.js spicy-lyrics-translator.js

# # Set the theme
# spicetify config current_theme SGlass

# # Apply changes
# spicetify apply


### VERSION 2

# #!/bin/bash

# # 1. Set the correct Spicetify directory for Mac
# S_DIR="$HOME/.config/spicetify"
# EXT_DIR="$S_DIR/Extensions"
# THEME_DIR="$S_DIR/Themes/SGlass"

# echo "🚀 Starting Spicetify Manual Setup..."

# # 2. Create directories
# mkdir -p "$EXT_DIR"
# mkdir -p "$THEME_DIR"

# # 3. Download Extensions
# echo "Downloading extensions..."
# curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/Extensions/keyboardShortcut.js -o "$EXT_DIR/keyboardShortcut.js"
# # Renaming shuffle+.js to shuffle.js to avoid config errors
# curl -fsSL "https://raw.githubusercontent.com/spicetify/cli/main/Extensions/shuffle+.js" -o "$EXT_DIR/shuffle.js"
# curl -fsSL https://raw.githubusercontent.com/Spikerko/spicy-lyrics/main/builds/spicy-lyrics.mjs -o "$EXT_DIR/spicy-lyrics.mjs"
# curl -fsSL https://raw.githubusercontent.com/huhridge/huh-spicetify-extensions/main/fullAlbumDate/fullAlbumDate.js -o "$EXT_DIR/fullAlbumDate.js"
# curl -fsSL https://raw.githubusercontent.com/daksh2k/Spicetify-stuff/master/volumePercentage/volumePercentage.js -o "$EXT_DIR/volumePercentage.js"
# curl -fsSL https://raw.githubusercontent.com/duffey/spicetify-furigana-lyrics/main/furigana-lyrics.js -o "$EXT_DIR/furigana-lyrics.js"
# curl -fsSL https://raw.githubusercontent.com/7xeh/SpicyLyricTranslator/main/spicy-lyrics-translator.js -o "$EXT_DIR/spicy-lyrics-translator.js"

# # 4. Download SGlass Theme (Liquid Glass)
# echo "Downloading SGlass theme..."
# curl -fsSL https://raw.githubusercontent.com/sasukemc7/sglass-spicetify/main/color.ini -o "$THEME_DIR/color.ini"
# curl -fsSL https://raw.githubusercontent.com/sasukemc7/sglass-spicetify/main/user.css -o "$THEME_DIR/user.css"

# # 5. Apply Configurations
# echo "Applying configurations..."
# # Note: shuffle.js is used here instead of shuffle+.js
# spicetify config extensions keyboardShortcut.js shuffle.js spicy-lyrics.mjs fullAlbumDate.js volumePercentage.js furigana-lyrics.js spicy-lyrics-translator.js
# spicetify config current_theme SGlass
# spicetify apply

# echo "✅ All done! If Spotify didn't restart, open it manually."


### VERSION 3

#!/bin/bash

# 1. Set Paths
S_DIR="$HOME/.config/spicetify"
EXT_DIR="$S_DIR/Extensions"
THEME_DIR="$S_DIR/Themes/Glassy"

echo "🧪 Starting Spicetify 'Glassy' Setup..."

# 2. Cleanup & Create Folders
mkdir -p "$EXT_DIR"
mkdir -p "$THEME_DIR"

# 3. Download "Glassy" Theme (The one with the real blur effect)
echo "📥 Downloading Glassy Theme..."
curl -fsSL https://raw.githubusercontent.com/morpheusthemes/spicetify-themes/master/Glassy/color.ini -o "$THEME_DIR/color.ini"
curl -fsSL https://raw.githubusercontent.com/morpheusthemes/spicetify-themes/master/Glassy/user.css -o "$THEME_DIR/user.css"

# 4. Download Extensions (Fixed URLs)
echo "📥 Downloading Extensions..."

# Spicy Lyrics (Corrected Main Path)
curl -fsSL https://raw.githubusercontent.com/Spikerko/spicy-lyrics/main/spicy-lyrics.js -o "$EXT_DIR/spicy-lyrics.js"

# Spicy Lyric Translator
curl -fsSL https://raw.githubusercontent.com/7xeh/SpicyLyricTranslator/main/spicy-lyrics-translator.js -o "$EXT_DIR/spicy-lyrics-translator.js"

# Keyboard Shortcuts & Shuffle
curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/Extensions/keyboardShortcut.js -o "$EXT_DIR/keyboardShortcut.js"
curl -fsSL "https://raw.githubusercontent.com/spicetify/cli/main/Extensions/shuffle+.js" -o "$EXT_DIR/shuffle.js"

# 5. Register and Apply
echo "⚙️  Configuring Spicetify..."

# Clear old extensions and add new ones
spicetify config extensions keyboardShortcut.js shuffle.js spicy-lyrics.js spicy-lyrics-translator.js
spicetify config current_theme Glassy
spicetify config color_scheme Nord-Dark # This is the best scheme for 'Liquid' look

spicetify apply

echo "✅ Success! Glassy theme and Spicy Lyrics should be active."