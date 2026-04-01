#!/bin/bash

# Δημιουργία του 5ου φακέλου
mkdir -p 5_Image_Generation

echo "🎨 Προσθέτω 25 Επαγγελματικά Image Prompts..."

# Λίστα θεμάτων για Εικόνες
image_topics=("Photorealistic_Portrait" "Minimalist_Logo" "Cyberpunk_Cityscape" "Isometric_Room" "Product_Photography" "3D_Character_Design" "Architectural_Viz" "Watercolor_Landscape" "App_UI_UX_Design" "Vintage_Poster" "Macro_Nature" "Anatomical_Sketch" "Luxury_Interior" "Sci-Fi_Vehicle" "Matte_Painting" "Pop_Art_Style" "Jewelry_CloseUp" "Flat_Illustration" "Double_Exposure" "Oil_Painting_Master" "Game_Environment" "Fashion_Editorial" "Surreal_Concept" "Typographic_Art" "Low_Poly_World")

# Συνάρτηση δημιουργίας αρχείου εικόνας
create_image_prompt() {
    local path=$1
    local title=$2
    cat <<EOT > "$path"
# 🎨 Image Generation: ${title//_/ }

**Tools:** Midjourney | DALL-E 3 | Stable Diffusion
**Style:** Professional Aesthetic

---

### 📝 The Professional Image Prompt
"**Subject:** {{detailed_description_of_subject}}
**Style:** ${title//_/ }, professional photography, 8k resolution, highly detailed.
**Lighting:** {{cinematic_lighting / soft_studio_glow}}
**Composition:** {{wide_angle / macro_close_up}}
**Technical:** --ar 16:9 --v 6.0 --stylize 250"

---
### 💡 Pro Tip
Για το Midjourney, προσθέστε παραμέτρους στο τέλος όπως \`--no text\` για να αποφύγετε γράμματα ή \`--chaos 10\` για πιο δημιουργικά αποτελέσματα.

[⬅️ Επιστροφή στο Μενού](../README.md)
EOT
}

# Loop για τα 25 αρχεία εικόνων
for i in {0..24}; do
    create_image_prompt "5_Image_Generation/prompt_$((i+1))_${image_topics[$i]}.md" "${image_topics[$i]}"
done

echo "✅ Ο 5ος φάκελος δημιουργήθηκε με επιτυχία!"