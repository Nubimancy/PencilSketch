#!/bin/bash

# Check for extensions organized by object type instead of functional modules

echo "Checking for Object-Type Organization (should be Module-based)"
echo "================================================================"
echo ""

# Extensions that weren't in the phase-based group
extensions=(
    "NimbusCoreFoundation"
    "NimbusSupply"
    "NimbusExhibition"
    "NimbusManufacturing"
    "BranMysticalRoutePlanning"
    "BranCaravanFestivalCoordination"
    "ThorinCommunityEventOrchestration"
    "WeltinaMultiHabitatManagement"
)

for ext in "${extensions[@]}"; do
    if [ ! -d "$ext/src" ]; then
        echo "SKIP: $ext (no src directory)"
        continue
    fi
    
    echo "Extension: $ext"
    echo "----------------------------------------"
    
    # Get top-level folders in src/
    folders=$(ls -1 "$ext/src" 2>/dev/null | grep -v "^\." || true)
    
    # Check if folders are object types
    object_type_folders=$(echo "$folders" | grep -E "^(Tables?|Pages?|Codeunits?|Enums?|TableExtensions?|PageExtensions?|Reports?|Queries?|XMLports?)" || true)
    
    if [ -n "$object_type_folders" ]; then
        echo "  STATUS: ORGANIZED BY OBJECT TYPE (needs reorganization)"
        echo "  Folders: $(echo "$folders" | tr '\n' ', ' | sed 's/,$//')"
        
        # Get unique namespaces
        namespaces=$(find "$ext/src" -name "*.al" -type f -exec grep -h "^namespace" {} \; | sed 's/namespace //; s/;//' | sort -u)
        
        if [ -n "$namespaces" ]; then
            echo "  Namespaces found:"
            echo "$namespaces" | while read ns; do
                module=$(echo "$ns" | awk -F'.' '{print $NF}')
                count=$(find "$ext/src" -name "*.al" -exec grep -l "^namespace $ns" {} \; | wc -l)
                echo "    - $module ($count files)"
            done
        fi
    else
        echo "  STATUS: Organized by modules (OK)"
        echo "  Folders: $(echo "$folders" | tr '\n' ', ' | sed 's/,$//')"
    fi
    
    echo ""
done
