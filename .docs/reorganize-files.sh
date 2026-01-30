#!/bin/bash

# File Reorganization Script
# Reorganizes AL files from phase-based folders to functional module folders
# based on namespace declarations

set -e  # Exit on error

INVENTORY=".docs/file-organization-inventory.tsv"
DRY_RUN="${DRY_RUN:-true}"  # Set to false to actually execute moves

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
    echo "Run generate-file-inventory.sh first"
    exit 1
fi

# Statistics
total_files=0
moved_files=0
skipped_files=0
errors=0

# Process each extension
extensions=$(tail -n +2 "$INVENTORY" | cut -f1 | sort -u)

for ext in $extensions; do
    echo "========================================================================"
    echo "Processing: $ext"
    echo "========================================================================"

    # Get all files for this extension that need reorganization
    files_to_move=$(grep "^$ext" "$INVENTORY" | awk -F'\t' '$7=="YES"')

    if [ -z "$files_to_move" ]; then
        echo "No files need reorganization in $ext"
        echo ""
        continue
    fi

    count=$(echo "$files_to_move" | wc -l)
    echo "Files to reorganize: $count"
    echo ""

    # Get unique modules for this extension
    modules=$(echo "$files_to_move" | cut -f6 | sort -u)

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

    # Move files
    echo "$files_to_move" | while IFS=$'\t' read -r extension filename current_path current_folder namespace module is_in_phase suggested_path; do
        source_file="$ext/$current_path"
        target_file="$ext/$suggested_path"

        # Check if source exists
        if [ ! -f "$source_file" ]; then
            echo "  ERROR: Source file not found: $source_file"
            ((errors++))
            continue
        fi

        # Check if target already exists
        if [ -f "$target_file" ]; then
            echo "  SKIP: Target already exists: $target_file"
            ((skipped_files++))
            continue
        fi

        # Perform move
        if [ "$DRY_RUN" = "true" ]; then
            echo "  [DRY RUN] $filename"
            echo "           FROM: $current_path"
            echo "           TO:   $suggested_path"
        else
            echo "  MOVE: $filename -> $module/"
            git mv "$source_file" "$target_file" 2>/dev/null || mv "$source_file" "$target_file"
            ((moved_files++))
        fi

        ((total_files++))
    done

    # Clean up empty Phase directories after moving
    if [ "$DRY_RUN" = "false" ]; then
        echo ""
        echo "Cleaning up empty Phase directories..."
        find "$ext/src" -type d -name "Phase*" -empty -delete 2>/dev/null || true

        # Remove Phase directories with only subdirectories (Enums, Tables, etc.) if they're empty
        for phase_dir in "$ext/src"/Phase*; do
            if [ -d "$phase_dir" ]; then
                # Check if only empty subdirectories remain
                if [ -z "$(find "$phase_dir" -type f)" ]; then
                    echo "  Removing empty phase directory: $phase_dir"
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
    echo "Files skipped (already exist): $skipped_files"
    echo "Errors: $errors"
fi
echo "========================================================================"

if [ "$DRY_RUN" = "true" ]; then
    echo ""
    echo "To execute the reorganization, run:"
    echo "  DRY_RUN=false .docs/reorganize-files.sh"
    echo ""
fi
