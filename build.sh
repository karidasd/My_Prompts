#!/bin/bash

# Καθαρισμός και προετοιμασία
rm -rf 1_Coding 2_Content_Creation 3_Social_Media 4_Business_Marketing
mkdir -p 1_Coding 2_Content_Creation 3_Social_Media 4_Business_Marketing

echo "🚀 Ξεκινάω τη δημιουργία 100 επαγγελματικών prompts... Περίμενε λίγο."

# --- ΛΙΣΤΕΣ ΘΕΜΑΤΩΝ ΓΙΑ ΚΑΘΕ ΚΑΤΗΓΟΡΙΑ ---
coding_topics=("Refactoring" "Bug_Hunter" "Unit_Testing" "SQL_Optimizer" "Security_Audit" "API_Design" "Documentation" "React_Expert" "Python_Automation" "Docker_Setup" "Architecture_Review" "CSS_Wizard" "Data_Science" "GitHub_Actions" "Mobile_Dev" "Legacy_Code" "Algorithm_Expert" "Microservices" "Cloud_Deploy" "Regex_Master" "Code_Review" "Interface_Design" "Performance_Tuning" "Library_Selection" "Career_Coach")

content_topics=("SEO_Article" "Email_Marketing" "Ghostwriting" "YouTube_Script" "Newsletter" "Sales_Copy" "Storytelling" "Ebook_Outline" "Press_Release" "Product_Description" "White_Paper" "Landing_Page" "Creative_Writing" "Technical_Writing" "Case_Study" "Speech_Writing" "Blog_Strategy" "Grammar_Fixer" "Podcast_Intro" "Translation_Pro" "Ad_Copy" "Tagline_Gen" "Interview_Prep" "Crisis_Comm" "Book_Review")

social_topics=("Viral_Hooks" "LinkedIn_Authority" "Instagram_Growth" "Twitter_Threads" "TikTok_Trends" "Content_Calendar" "Bio_Optimization" "Engagement_Hacks" "Community_Manager" "Ad_Targeting" "Influencer_Pitch" "Hashtag_Strategy" "Video_Captions" "Brand_Voice" "Contest_Ideas" "DM_Sales" "Pinterest_SEO" "Analytics_Report" "User_Generated" "Trend_Analysis" "Meme_Marketing" "Webinar_Promo" "FB_Group_Growth" "Social_Audit" "Crisis_Response")

business_topics=("SWOT_Analysis" "Marketing_Plan" "Cold_Email" "Startup_Pitch" "Competitor_Research" "Pricing_Strategy" "Customer_Persona" "Market_Entry" "Business_Model" "Growth_Hacking" "Sales_Funnel" "Partnership_Pitch" "Financial_Advice" "Negotiation_Pro" "Time_Management" "Brand_Identity" "Risk_Assessment" "HR_Policies" "Executive_Summary" "E-commerce_Strategy" "B2B_Sales" "Retention_Plan" "Investor_Update" "Product_Launch" "Legal_Basics")

# --- ΣΥΝΑΡΤΗΣΗ ΔΗΜΙΟΥΡΓΙΑΣ ΑΡΧΕΙΟΥ ---
create_prompt() {
    local path=$1
    local title=$2
    local cat_name=$3
    cat <<EOT > "$path"
# 🚀 Professional $cat_name: ${title//_/ }

**Role:** Expert Senior Specialist in $cat_name
**Framework:** Chain-of-Thought & Persona-Driven Prompting

---

### 🎯 Objective
Βελτιστοποιημένη οδηγία για την εργασία: **${title//_/ }**.

### 📝 The Professional Prompt
"Ενέργησε ως κορυφαίος εμπειρογνώμονας στον τομέα του $cat_name. 
**Πλαίσιο:** Θέλω να ολοκληρώσεις την εργασία '${title//_/ }' με τα εξής κριτήρια:

1. **Ανάλυση:** Πρώτα, εξέτασε τις παραμέτρους {{parameters}}.
2. **Δομή:** Χρησιμοποίησε τη μορφή {{format}} για το αποτέλεσμα.
3. **Ποιότητα:** Δώσε έμφαση σε {{priority - π.χ. ταχύτητα, λεπτομέρεια, δημιουργικότητα}}.

**Δεδομένα Εισόδου:**
{{input_data}}

**Περιορισμοί:**
- Μην χρησιμοποιήσεις {{avoid}}.
- Το ύφος πρέπει να είναι {{tone}}.

Απάντησε βήμα-βήμα για να διασφαλίσεις την ακρίβεια."

---
[⬅️ Επιστροφή στο Μενού](../README.md)
EOT
}

# --- ΕΚΤΕΛΕΣΗ LOOP ΓΙΑ 100 ΑΡΧΕΙΑ ---
for i in {0..24}; do
    create_prompt "1_Coding/prompt_$((i+1))_${coding_topics[$i]}.md" "${coding_topics[$i]}" "Coding"
    create_prompt "2_Content_Creation/prompt_$((i+1))_${content_topics[$i]}.md" "${content_topics[$i]}" "Content"
    create_prompt "3_Social_Media/prompt_$((i+1))_${social_topics[$i]}.md" "${social_topics[$i]}" "Social_Media"
    create_prompt "4_Business_Marketing/prompt_$((i+1))_${business_topics[$i]}.md" "${business_topics[$i]}" "Business"
done

echo "✅ Η βιβλιοθήκη ενημερώθηκε με 100 ΔΙΑΦΟΡΕΤΙΚΑ prompts!"