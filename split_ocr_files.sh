#!/bin/bash

# Script to split OCR results into individual files
# Creates 10 separate markdown files in src/files/md directory

# Create the output directory if it doesn't exist
mkdir -p src/files/md

# Input file
INPUT_FILE="src/files/ocr_results_stc_channels.md"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file $INPUT_FILE not found!"
    exit 1
fi

# Function to extract content between two patterns
extract_section() {
    local start_pattern="$1"
    local end_pattern="$2"
    local output_file="$3"
    
    # Extract content from start pattern to end pattern (or end of file)
    awk "/$start_pattern/,/$end_pattern/" "$INPUT_FILE" | \
    sed "1d" | \
    sed '$d' > "$output_file"
}

# Function to extract the last section (no end pattern)
extract_last_section() {
    local start_pattern="$1"
    local output_file="$2"
    
    # Extract content from start pattern to end of file
    awk "/$start_pattern/,0" "$INPUT_FILE" | \
    sed "1d" > "$output_file"
}

echo "Splitting OCR results into individual files..."

# File 1: التعاميم.pdf
extract_section "## File 1: التعاميم.pdf" "## File 2:" "src/files/md/التعاميم.md"

# File 2: مفتاح سياسة الاستخدام العادل و شروط تفعيل مفتاح سياسة الاستخدام الغير محدود..pdf
extract_section "## File 2: مفتاح سياسة الاستخدام العادل و شروط تفعيل مفتاح سياسة الاستخدام الغير محدود..pdf" "## File 3:" "src/files/md/مفتاح_سياسة_الاستخدام_العادل.md"

# File 3: نظام CRMوقواعد الاجهزة عبر نظام LMS.pdf
extract_section "## File 3: نظام CRMوقواعد الاجهزة عبر نظام LMS.pdf" "## File 4:" "src/files/md/نظام_CRM_وقواعد_الاجهزة_عبر_نظام_LMS.md"

# File 4: _المادة التدريبيه ل تعميم الغاء الخدمات.pdf
extract_section "## File 4: \\\\_المادة التدريبيه ل تعميم الغاء الخدمات.pdf" "## File 5:" "src/files/md/المادة_التدريبية_لتعميم_الغاء_الخدمات.md"

# File 5: CB2BTelco تعاميم.pdf
extract_section "## File 5: CB2BTelco تعاميم.pdf" "## File 6:" "src/files/md/CB2BTelco_تعاميم.md"

# File 6: CB2BTelco.pdf
extract_section "## File 6: CB2BTelco.pdf" "## File 7:" "src/files/md/CB2BTelco.md"

# File 7: SoHo announcement.pdf
extract_section "## File 7: SoHo announcement.pdf" "## File 8:" "src/files/md/SoHo_announcement.md"

# File 8: بيانات وتفاصيل الباقات المستهدفة لـ سياسة الاستخدام العادل و شروط تفعيل مفتاح سياسة الاستخدام الغير محدود. (2).pdf
extract_section "## File 8: بيانات وتفاصيل الباقات المستهدفة لـ سياسة الاستخدام العادل و شروط تفعيل مفتاح سياسة الاستخدام الغير محدود. \\(2\\).pdf" "## File 9:" "src/files/md/بيانات_وتفاصيل_الباقات_المستهدفة.md"

# File 9: تعاميم الاسبوع الثاني من سبتمبر Teleco (1).pdf
extract_section "## File 9: تعاميم الاسبوع الثاني من سبتمبر Teleco \\(1\\).pdf" "## File 10:" "src/files/md/تعاميم_الاسبوع_الثاني_من_سبتمبر_Teleco.md"

# File 10: تعاميم سوهو pdf.pdf (last file)
extract_last_section "## File 10: تعاميم سوهو pdf.pdf" "src/files/md/تعاميم_سوهو_pdf.md"

echo "Successfully created 10 files in src/files/md directory:"
echo "1. التعاميم.md"
echo "2. مفتاح_سياسة_الاستخدام_العادل.md"
echo "3. نظام_CRM_وقواعد_الاجهزة_عبر_نظام_LMS.md"
echo "4. المادة_التدريبية_لتعميم_الغاء_الخدمات.md"
echo "5. CB2BTelco_تعاميم.md"
echo "6. CB2BTelco.md"
echo "7. SoHo_announcement.md"
echo "8. بيانات_وتفاصيل_الباقات_المستهدفة.md"
echo "9. تعاميم_الاسبوع_الثاني_من_سبتمبر_Teleco.md"
echo "10. تعاميم_سوهو_pdf.md"

echo ""
echo "Files created successfully!"
