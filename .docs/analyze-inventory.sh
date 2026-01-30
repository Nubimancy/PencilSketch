#!/bin/bash

TSV=".docs/file-organization-inventory.tsv"

echo "========================================================================"
echo "FILE ORGANIZATION AUDIT SUMMARY"
echo "========================================================================"
echo ""

# Count files needing reorganization by extension
echo "FILES NEEDING REORGANIZATION BY EXTENSION:"
echo "------------------------------------------------------------------------"

tail -n +2 "$TSV" | awk -F'\t' '$7=="YES"' | cut -f1 | sort | uniq -c | sort -rn | while read count ext; do
    printf "%-50s %4d files\n" "$ext" "$count"
done

echo ""
echo "TOTAL FILES NEEDING REORGANIZATION:"
total=$(tail -n +2 "$TSV" | awk -F'\t' '$7=="YES"' | wc -l)
echo "$total files"

echo ""
echo "========================================================================"
echo "MODULE BREAKDOWN (Functional modules identified from namespaces)"
echo "========================================================================"
echo ""

# For each extension, show unique modules
for ext in $(tail -n +2 "$TSV" | cut -f1 | sort -u); do
    echo "Extension: $ext"
    echo "------------------------------------------------------------------------"
    
    modules=$(grep "^$ext" "$TSV" | cut -f6 | sort -u | tr '\n' ', ' | sed 's/,$//')
    echo "Modules: $modules"
    
    # Count files per module
    grep "^$ext" "$TSV" | cut -f6 | sort | uniq -c | while read count mod; do
        inphase=$(grep "^$ext" "$TSV" | awk -F'\t' -v m="$mod" '$6==m && $7=="YES"' | wc -l)
        printf "  %-30s %3d files (%d in Phase folders)\n" "$mod" "$count" "$inphase"
    done
    echo ""
done

echo "========================================================================"
echo "SAMPLE REORGANIZATION MAPPINGS"
echo "========================================================================"
echo ""
echo "Extension: BranArcaneScrollProcessing"
echo "------------------------------------------------------------------------"
grep "^BranArcaneScrollProcessing" "$TSV" | head -10 | awk -F'\t' '{printf "  %-70s -> %s\n", $3, $8}'

echo ""
echo "Full inventory available in: $TSV"
echo "========================================================================"
