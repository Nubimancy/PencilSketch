#!/bin/bash

# File Reorganization Script v2
# Reorganizes AL files from phase-based folders to functional module folders

INVENTORY=".docs/file-organization-inventory.tsv"
DRY_RUN="${DRY_RUN:-true}"

if [ "$DRY_RUN" = "true" ]; then
    echo "========================================================================"
    echo "DRY RUN MODE (no files will be moved)"
    echo "Set DRY_RUN=false to actually execute file moves"
    echo "========================================================================"
    echo ""
fi

echo "File Reorganization Script"
echo "Source: $INVENTORY"
echo ""

# Check if inventory exists
if [ ! -f "$INVENTORY" ]; then
    echo "ERROR: Inventory file not found: $INVENTORY"
    exit 1
fi

# Process files
total_files=0
moved_files=0
skipped_files=0
errors=0

# Get unique extensions
extensions=$(tail -n +2 "$INVENTORY" | cut -f1 | sort -u)

for ext in $extensions; do
    echo "========================================================================"
    echo "Processing: $ext"
    echo "========================================================================"

    # Get unique modules for this extension (only files in Phase folders)
    modules=$(grep "^$ext" "$INVENTORY" | awk -F'\t' '$7=="YES" {print $6}' | sort -u)

    # Create module directories
    for module in $modules; do
        target_dir="$ext/src/$module"
        if [ ! -d "$target_dir" ]; then
            if [ "$DRY_RUN" = "true" ]; then
                echo "[DRY RUN] Would create: $target_dir"
            else
                echo "Creating directory: $target_dir"
                mkdir -p "$target_dir"
            fi
        fi
    done

    # Process each file that needs to move
    grep "^$ext" "$INVENTORY" | awk -F'\t' '$7=="YES"' | while IFS=$'\t' read -r extension filename current_path current_folder namespace module is_in_phase suggested_path; do
        source_file="$ext/$current_path"
        target_file="$ext/$suggested_path"

        # Check if source exists
        if [ ! -f "$source_file" ]; then
            echo "  ERROR: Source not found: $source_file"
            errors=$((errors + 1))
            continue
        fi

        # Check if target already exists
        if [ -f "$target_file" ]; then
            echo "  SKIP: Target exists: $(basename "$target_file")"
            skipped_files=$((skipped_files + 1))
            continue
        fi

        # Perform move
        if [ "$DRY_RUN" = "true" ]; then
            echo "  [DRY RUN] $filename -> $module/"
        else
            echo "  MOVE: $filename -> $module/"
            git mv "$source_file" "$target_file" 2>/dev/null || mv "$source_file" "$target_file"
            moved_files=$((moved_files + 1))
        fi

        total_files=$((total_files + 1))
    done

    # Clean up empty Phase directories
    if [ "$DRY_RUN" = "false" ]; then
        echo ""
        echo "Cleaning up empty Phase directories..."

        # Find all Phase directories
        for phase_dir in "$ext/src"/Phase*; do
            if [ -d "$phase_dir" ]; then
                # Check if directory is empty or only has empty subdirectories
                file_count=$(find "$phase_dir" -type f | wc -l)
                if [ "$file_count" -eq 0 ]; then
                    echo "  Removing empty: $(basename "$phase_dir")"
                    rm -rf "$phase_dir"
                fi
            fi
        done
    fi

    echo ""
done

echo "========================================================================"
echo "SUMMARY"
echo "========================================================================"
echo "Total files processed: $total_files"
if [ "$DRY_RUN" = "true" ]; then
    echo "Files that would be moved: $total_files"
else
    echo "Files moved: $moved_files"
    echo "Files skipped: $skipped_files"
    echo "Errors: $errors"
fi
echo "========================================================================"

if [ "$DRY_RUN" = "true" ]; then
    echo ""
    echo "To execute the reorganization, run:"
    echo "  DRY_RUN=false .docs/reorganize-files-v2.sh"
fi
