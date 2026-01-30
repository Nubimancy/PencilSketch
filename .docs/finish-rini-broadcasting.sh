#!/bin/bash

# Finish reorganizing RiniMultiRealmSportsBroadcasting
# Move remaining files from Phase folders to module folders

EXT="RiniMultiRealmSportsBroadcasting"
DRY_RUN="${DRY_RUN:-true}"

if [ "$DRY_RUN" = "true" ]; then
    echo "========================================================================"
    echo "DRY RUN MODE"
    echo "========================================================================"
    echo ""
fi

echo "Finishing reorganization: $EXT"
echo "Moving remaining files from Phase folders to module folders"
echo ""

# Map of files to move
declare -A moves=(
    ["src/Phase1-CrossArenaCommunication/BroadcastDistributionEngine.Codeunit.al"]="src/Communication/BroadcastDistributionEngine.Codeunit.al"
    ["src/Phase1-CrossArenaCommunication/BroadcastManagementConsole.Page.al"]="src/Communication/BroadcastManagementConsole.Page.al"
    ["src/Phase1-CrossArenaCommunication/BroadcastMessage.Table.al"]="src/Communication/BroadcastMessage.Table.al"
    ["src/Phase2-CulturalEventPromotion/CulturalPromotionValidator.Codeunit.al"]="src/Promotion/CulturalPromotionValidator.Codeunit.al"
    ["src/Phase2-CulturalEventPromotion/LoyaltyProgram.Table.al"]="src/Promotion/LoyaltyProgram.Table.al"
    ["src/Phase2-CulturalEventPromotion/PromotionalCampaign.Table.al"]="src/Promotion/PromotionalCampaign.Table.al"
    ["src/Phase2-CulturalEventPromotion/PromotionalCampaignWorkspace.Page.al"]="src/Promotion/PromotionalCampaignWorkspace.Page.al"
    ["src/Phase3-PortalCoordination/PeakPortalCoordination.Page.al"]="src/Portal/PeakPortalCoordination.Page.al"
    ["src/Phase3-PortalCoordination/PortalCapacityOptimizer.Codeunit.al"]="src/Portal/PortalCapacityOptimizer.Codeunit.al"
    ["src/Phase3-PortalCoordination/PortalMageService.Table.al"]="src/Portal/PortalMageService.Table.al"
    ["src/Phase3-PortalCoordination/PortalReservation.Table.al"]="src/Portal/PortalReservation.Table.al"
    ["src/Phase4-SeasonNarrative/FanEngagementAnalytics.Page.al"]="src/Narrative/FanEngagementAnalytics.Page.al"
    ["src/Phase4-SeasonNarrative/FanEngagementMetric.Table.al"]="src/Narrative/FanEngagementMetric.Table.al"
    ["src/Phase4-SeasonNarrative/HallOfFame.Page.al"]="src/Narrative/HallOfFame.Page.al"
    ["src/Phase4-SeasonNarrative/HallOfFameEntry.Table.al"]="src/Narrative/HallOfFameEntry.Table.al"
    ["src/Phase4-SeasonNarrative/NarrativeTracker.Codeunit.al"]="src/Narrative/NarrativeTracker.Codeunit.al"
    ["src/Phase4-SeasonNarrative/SeasonNarrative.Table.al"]="src/Narrative/SeasonNarrative.Table.al"
    ["src/Phase4-SeasonNarrative/SeasonOverviewDashboard.Page.al"]="src/Narrative/SeasonOverviewDashboard.Page.al"
)

moved=0
errors=0

for source in "${!moves[@]}"; do
    target="${moves[$source]}"
    source_file="$EXT/$source"
    target_file="$EXT/$target"
    
    if [ ! -f "$source_file" ]; then
        echo "ERROR: Source not found: $source_file"
        errors=$((errors + 1))
        continue
    fi
    
    if [ -f "$target_file" ]; then
        echo "CONFLICT: Target exists: $target_file"
        echo "  Comparing files..."
        
        if cmp -s "$source_file" "$target_file"; then
            echo "  FILES IDENTICAL - removing source file"
            if [ "$DRY_RUN" = "false" ]; then
                rm "$source_file"
            fi
        else
            echo "  FILES DIFFER - manual intervention needed!"
            errors=$((errors + 1))
        fi
        continue
    fi
    
    if [ "$DRY_RUN" = "true" ]; then
        echo "[DRY RUN] Move: $(basename "$source") -> $(dirname "$target" | sed 's|src/||')/"
    else
        echo "Move: $(basename "$source") -> $(dirname "$target" | sed 's|src/||')/"
        git mv "$source_file" "$target_file" 2>/dev/null || mv "$source_file" "$target_file"
        moved=$((moved + 1))
    fi
done

echo ""
echo "Cleaning up empty Phase folders..."

if [ "$DRY_RUN" = "false" ]; then
    for phase_dir in "$EXT/src"/Phase*; do
        if [ -d "$phase_dir" ]; then
            if [ -z "$(ls -A "$phase_dir")" ]; then
                echo "  Removing: $(basename "$phase_dir")"
                rmdir "$phase_dir"
            fi
        fi
    done
fi

echo ""
echo "========================================================================"
echo "SUMMARY"
echo "========================================================================"
if [ "$DRY_RUN" = "true" ]; then
    echo "Files that would be processed: ${#moves[@]}"
else
    echo "Files moved: $moved"
    echo "Errors: $errors"
fi
echo "========================================================================"

if [ "$DRY_RUN" = "true" ]; then
    echo ""
    echo "To execute: DRY_RUN=false .docs/finish-rini-broadcasting.sh"
fi
