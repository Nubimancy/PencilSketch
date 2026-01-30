#!/bin/bash

# Generate comprehensive file inventory showing namespace vs current folder mismatch

OUTPUT=".docs/file-organization-inventory.tsv"

echo -e "Extension\tFileName\tCurrentPath\tCurrentFolder\tNamespace\tModule\tIsInPhaseFolder\tSuggestedPath" > "$OUTPUT"

# Extensions with potential phase-based organization
extensions=(
    "BranArcaneScrollProcessing"
    "DelyraEnchantmentRefreshServices"
    "DelyraMultiplanarWorkCenters"
    "DelyraPortalShopManagement"
    "RiniDimensionalTournamentBrackets"
    "RiniFighterProgressionAnalytics"
    "RiniMultiRealmSportsBroadcasting"
    "ThorinDwarvenAleQualityTracking"
    "ThorinTavernNetworkRelationshipManagement"
    "WeltinaAdvancedCreatureCareProtocols"
    "WeltinaPatronAuctionManagement"
)

for ext in "${extensions[@]}"; do
    if [ ! -d "$ext" ]; then
        echo "WARNING: $ext not found"
        continue
    fi
    
    echo "Processing: $ext"
    
    # Find all .al files
    find "$ext" -name "*.al" -type f | while read -r filepath; do
        filename=$(basename "$filepath")
        
        # Extract namespace from file
        namespace=$(grep -m 1 "^namespace " "$filepath" | sed 's/namespace \(.*\);/\1/' | tr -d ' ')
        
        if [ -z "$namespace" ]; then
            continue
        fi
        
        # Extract module (last part of namespace)
        module=$(echo "$namespace" | awk -F'.' '{print $NF}')
        
        # Get relative path from extension root
        relpath="${filepath#$ext/}"
        
        # Get current folder (first folder under src/)
        currentfolder=$(echo "$relpath" | sed 's|^src/\([^/]*\)/.*|\1|')
        
        # Check if in Phase folder
        if [[ "$currentfolder" =~ ^Phase[0-9] ]]; then
            isInPhaseFolder="YES"
        else
            isInPhaseFolder="NO"
        fi
        
        # Suggested path based on module
        suggestedpath="src/$module/$filename"
        
        echo -e "$ext\t$filename\t$relpath\t$currentfolder\t$namespace\t$module\t$isInPhaseFolder\t$suggestedpath" >> "$OUTPUT"
    done
done

echo ""
echo "Inventory generated: $OUTPUT"
