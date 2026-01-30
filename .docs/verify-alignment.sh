#!/bin/bash

# Verify that all file paths align with their namespaces

INVENTORY=".docs/file-organization-inventory.tsv"

echo "Verifying File Path ↔ Namespace Alignment"
echo "=========================================================================="
echo ""

# Check for misalignments (where IsInPhaseFolder = YES)
misaligned=$(tail -n +2 "$INVENTORY" | awk -F'\t' '$7=="YES"')

if [ -z "$misaligned" ]; then
    echo "✅ SUCCESS: All files are correctly organized!"
    echo ""
    echo "All file paths now match their namespace modules."
    echo ""
    
    # Show summary by extension
    echo "Extension Summary:"
    echo "------------------------------------------------------------------------"
    
    tail -n +2 "$INVENTORY" | cut -f1 | sort -u | while read ext; do
        total=$(grep "^$ext" "$INVENTORY" | wc -l)
        modules=$(grep "^$ext" "$INVENTORY" | cut -f6 | sort -u | wc -l)
        module_list=$(grep "^$ext" "$INVENTORY" | cut -f6 | sort -u | tr '\n' ', ' | sed 's/,$//')
        
        printf "%-50s %3d files, %2d modules\n" "$ext" "$total" "$modules"
        printf "  Modules: %s\n" "$module_list"
    done
    
    echo ""
    echo "Total files checked: $(tail -n +2 "$INVENTORY" | wc -l)"
    
else
    echo "❌ MISALIGNMENT DETECTED!"
    echo ""
    echo "The following files are NOT in folders matching their namespace:"
    echo "------------------------------------------------------------------------"
    
    echo "$misaligned" | while IFS=$'\t' read -r ext filename current_path folder namespace module isphase suggested; do
        echo "Extension: $ext"
        echo "  File: $filename"
        echo "  Current:  $current_path"
        echo "  Expected: $suggested"
        echo "  Namespace: $namespace"
        echo ""
    done
    
    count=$(echo "$misaligned" | wc -l)
    echo "Total misaligned files: $count"
fi

echo ""
echo "========================================================================"
