#!/bin/bash

# Compare purpose of conflicting files

EXT="RiniMultiRealmSportsBroadcasting"

echo "Detailed Conflict Analysis"
echo "========================================================================"
echo ""

# Function to extract table/page caption
get_caption() {
    grep -m 1 "Caption = " "$1" | sed "s/.*Caption = '\(.*\)';/\1/"
}

# Function to count procedures
count_procedures() {
    grep -c "procedure " "$1" 2>/dev/null || echo "0"
}

compare_file() {
    local phase_file="$1"
    local module_file="$2"
    local filename=$(basename "$phase_file")
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "FILE: $filename"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    phase_caption=$(get_caption "$phase_file")
    module_caption=$(get_caption "$module_file")
    
    echo "Phase Caption:  '$phase_caption'"
    echo "Module Caption: '$module_caption'"
    
    if [ "$phase_caption" != "$module_caption" ]; then
        echo "⚠️  DIFFERENT CAPTIONS - Likely different purposes!"
    fi
    
    phase_procs=$(count_procedures "$phase_file")
    module_procs=$(count_procedures "$module_file")
    
    echo "Phase Procedures:  $phase_procs"
    echo "Module Procedures: $module_procs"
    
    # Show first few field names for tables
    if [[ "$filename" == *.Table.al ]]; then
        echo ""
        echo "Phase Fields:"
        grep "field([0-9]" "$phase_file" | head -5 | sed 's/.*field([0-9]*; "\([^"]*\)".*/  - \1/'
        
        echo "Module Fields:"
        grep "field([0-9]" "$module_file" | head -5 | sed 's/.*field([0-9]*; "\([^"]*\)".*/  - \1/'
    fi
    
    echo ""
}

# Check each conflict
compare_file "$EXT/src/Phase2-CulturalEventPromotion/LoyaltyProgram.Table.al" \
            "$EXT/src/Promotion/LoyaltyProgram.Table.al"

compare_file "$EXT/src/Phase2-CulturalEventPromotion/PromotionalCampaign.Table.al" \
            "$EXT/src/Promotion/PromotionalCampaign.Table.al"

compare_file "$EXT/src/Phase3-PortalCoordination/PortalMageService.Table.al" \
            "$EXT/src/Portal/PortalMageService.Table.al"

compare_file "$EXT/src/Phase3-PortalCoordination/PortalReservation.Table.al" \
            "$EXT/src/Portal/PortalReservation.Table.al"

compare_file "$EXT/src/Phase4-SeasonNarrative/SeasonNarrative.Table.al" \
            "$EXT/src/Narrative/SeasonNarrative.Table.al"

