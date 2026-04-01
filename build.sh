#!/bin/bash

# 1. Δημιουργία των 4 βασικών φακέλων
mkdir -p 1_Coding 2_Content_Creation 3_Social_Media 4_Business_Marketing

# 2. Δημιουργία του κεντρικού README (Η "βιτρίνα" σου)
cat <<EOT > README.md
# 🚀 My Prompt Engineering Library
Μια συλλογή από 100 επαγγελματικά prompts.

## 🗂️ Κατηγορίες
| Κατηγορία | Περιγραφή | Σύνδεσμος |
| :--- | :--- | :--- |
| 💻 **Coding** | Προγραμματισμός | [Browse](./1_Coding) |
| ✍️ **Content** | Συγγραφή Κειμένων | [Browse](./2_Content_Creation) |
| 📱 **Social Media** | Διαχείριση Social | [Browse](./3_Social_Media) |
| 📊 **Business** | Επιχειρηματικότητα | [Browse](./4_Business_Marketing) |
EOT

# 3. Δημιουργία 25 αρχείων σε κάθε φάκελο (Σύνολο 100)
for i in {1..25}; do
    echo -e "# Coding Prompt #$i\n\n**Role:** Senior Dev\n**Prompt:** {{task}}" > 1_Coding/prompt_$i.md
    echo -e "# Content Prompt #$i\n\n**Role:** Copywriter\n**Prompt:** {{topic}}" > 2_Content_Creation/prompt_$i.md
    echo -e "# Social Prompt #$i\n\n**Role:** SM Manager\n**Prompt:** {{platform}}" > 3_Social_Media/prompt_$i.md
    echo -e "# Business Prompt #$i\n\n**Role:** Strategist\n**Prompt:** {{analysis}}" > 4_Business_Marketing/prompt_$i.md
done

echo "✅ Επιτυχία! Δημιουργήθηκαν 100 αρχεία."