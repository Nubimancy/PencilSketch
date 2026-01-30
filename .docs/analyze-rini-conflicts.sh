#!/bin/bash

echo "Analyzing RiniMultiRealmSportsBroadcasting Conflicts"
echo "========================================================================"
echo ""

EXT="RiniMultiRealmSportsBroadcasting"

# List all conflicting files
declare -a phase_files=(
    "src/Phase1-CrossArenaCommunication/BroadcastDistributionEngine.Codeunit.al"
    "src/Phase1-CrossArenaCommunication/BroadcastManagementConsole.Page.al"
    "src/Phase1-CrossArenaCommunication/BroadcastMessage.Table.al"
    "src/Phase2-CulturalEventPromotion/CulturalPromotionValidator.Codeunit.al"
    "src/Phase2-CulturalEventPromotion/LoyaltyProgram.Table.al"
    "src/Phase2-CulturalEventPromotion/PromotionalCampaign.Table.al"
    "src/Phase2-CulturalEventPromotion/PromotionalCampaignWorkspace.Page.al"
    "src/Phase3-PortalCoordination/PeakPortalCoordination.Page.al"
    "src/Phase3-PortalCoordination/PortalCapacityOptimizer.Codeunit.al"
    "src/Phase3-PortalCoordination/PortalMageService.Table.al"
    "src/Phase3-PortalCoordination/PortalReservation.Table.al"
    "src/Phase4-SeasonNarrative/FanEngagementAnalytics.Page.al"
    "src/Phase4-SeasonNarrative/FanEngagementMetric.Table.al"
    "src/Phase4-SeasonNarrative/HallOfFame.Page.al"
    "src/Phase4-SeasonNarrative/HallOfFameEntry.Table.al"
    "src/Phase4-SeasonNarrative/NarrativeTracker.Codeunit.al"
    "src/Phase4-SeasonNarrative/SeasonNarrative.Table.al"
    "src/Phase4-SeasonNarrative/SeasonOverviewDashboard.Page.al"
)

for phase_file in "${phase_files[@]}"; do
    filename=$(basename "$phase_file")
    
    # Find corresponding module file
    module_file=$(find "$EXT/src"/{Communication,Promotion,Portal,Narrative} -name "$filename" 2>/dev/null | head -1)
    
    if [ -z "$module_file" ] || [ ! -f "$module_file" ]; then
        echo "ERROR: No module version found for $filename"
        continue
    fi
    
    echo "File: $filename"
    echo "  Phase:  $phase_file"
    echo "  Module: $module_file"
    
    # Extract object ID from both
    phase_objid=$(grep -E "^(table|page|codeunit|enum)" "$EXT/$phase_file" | head -1 | grep -oP '\d+' | head -1)
    module_objid=$(grep -E "^(table|page|codeunit|enum)" "$module_file" | head -1 | grep -oP '\d+' | head -1)
    
    echo "  Phase Object ID:  $phase_objid"
    echo "  Module Object ID: $module_objid"
    
    # Count lines
    phase_lines=$(wc -l < "$EXT/$phase_file")
    module_lines=$(wc -l < "$module_file")
    
    echo "  Phase Lines:  $phase_lines"
    echo "  Module Lines: $module_lines"
    
    if [ "$phase_objid" != "$module_objid" ]; then
        echo "  ⚠️  OBJECT ID CONFLICT!"
    fi
    
    if [ "$phase_lines" -gt "$module_lines" ]; then
        echo "  📊 Phase version is longer (likely more complete)"
    elif [ "$module_lines" -gt "$phase_lines" ]; then
        echo "  📊 Module version is longer (likely more complete)"
    else
        echo "  📊 Same length"
    fi
    
    echo ""
done
