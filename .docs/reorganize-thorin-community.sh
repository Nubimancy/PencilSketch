#!/bin/bash

# Reorganize ThorinCommunityEventOrchestration from object-type to module-based structure

INVENTORY=".docs/thorin-community-event-inventory.tsv"
EXT="ThorinCommunityEventOrchestration"
DRY_RUN="${DRY_RUN:-true}"

if [ "$DRY_RUN" = "true" ]; then
    echo "========================================================================"
    echo "DRY RUN MODE (no files will be moved)"
    echo "Set DRY_RUN=false to actually execute file moves"
    echo "========================================================================"
    echo ""
fi

echo "Reorganizing: $EXT"
echo "From: Object-type folders (Codeunits, Tables, Pages, Enums, etc.)"
echo "To:   Module folders (Collaboration, Event, Transport)"
echo ""

# Get unique modules
modules=$(tail -n +2 "$INVENTORY" | cut -f5 | sort -u)

echo "Modules to create:"
for module in $modules; do
    count=$(grep -c $'\t'"$module"$'\t' "$INVENTORY")
    echo "  - $module ($count files)"
done
echo ""

# Create module directories
for module in $modules; do
    target_dir="$EXT/src/$module"
    if [ ! -d "$target_dir" ]; then
        if [ "$DRY_RUN" = "true" ]; then
            echo "[DRY RUN] Would create: $target_dir"
        else
            echo "Creating: $target_dir"
            mkdir -p "$target_dir"
        fi
    fi
done

echo ""
echo "Moving files:"
echo "----------------------------------------"

moved=0
skipped=0

# Process each file
tail -n +2 "$INVENTORY" | while IFS=$'\t' read -r filename current_path current_folder namespace module suggested_path; do
    source_file="$EXT/$current_path"
    target_file="$EXT/$suggested_path"
    
    if [ ! -f "$source_file" ]; then
        echo "  ERROR: Source not found: $source_file"
        continue
    fi
    
    if [ -f "$target_file" ]; then
        echo "  SKIP: $filename (already exists)"
        skipped=$((skipped + 1))
        continue
    fi
    
    if [ "$DRY_RUN" = "true" ]; then
        echo "  [DRY RUN] $filename -> $module/"
    else
        echo "  MOVE: $filename -> $module/"
        git mv "$source_file" "$target_file" 2>/dev/null || mv "$source_file" "$target_file"
        moved=$((moved + 1))
    fi
done

echo ""
echo "Cleaning up empty object-type folders:"
echo "----------------------------------------"

if [ "$DRY_RUN" = "false" ]; then
    for objtype_dir in "$EXT/src"/{Codeunits,Tables,Pages,Enums,TableExtensions,PageExtensions}; do
        if [ -d "$objtype_dir" ]; then
            if [ -z "$(ls -A "$objtype_dir")" ]; then
                echo "  Removing empty: $(basename "$objtype_dir")"
                rmdir "$objtype_dir"
            fi
        fi
    done
else
    echo "  [DRY RUN] Would remove: Codeunits, Tables, Pages, Enums, TableExtensions (if empty)"
fi

echo ""
echo "========================================================================"
echo "SUMMARY"
echo "========================================================================"
if [ "$DRY_RUN" = "true" ]; then
    echo "Files that would be moved: 31"
else
    echo "Files moved: $moved"
    echo "Files skipped: $skipped"
fi
echo "========================================================================"

if [ "$DRY_RUN" = "true" ]; then
    echo ""
    echo "To execute, run:"
    echo "  DRY_RUN=false .docs/reorganize-thorin-community.sh"
fi
