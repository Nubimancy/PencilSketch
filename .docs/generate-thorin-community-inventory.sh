#!/bin/bash

OUTPUT=".docs/thorin-community-event-inventory.tsv"

echo -e "FileName\tCurrentPath\tCurrentFolder\tNamespace\tModule\tSuggestedPath" > "$OUTPUT"

ext="ThorinCommunityEventOrchestration"

find "$ext/src" -name "*.al" -type f | while read -r filepath; do
    filename=$(basename "$filepath")
    
    # Extract namespace
    namespace=$(grep -m 1 "^namespace " "$filepath" | sed 's/namespace \(.*\);/\1/' | tr -d ' ')
    
    if [ -z "$namespace" ]; then
        continue
    fi
    
    # Extract module (last part of namespace)
    module=$(echo "$namespace" | awk -F'.' '{print $NF}')
    
    # Get relative path from extension root
    relpath="${filepath#$ext/}"
    
    # Get current folder
    currentfolder=$(echo "$relpath" | sed 's|^src/\([^/]*\)/.*|\1|')
    
    # Suggested path
    suggestedpath="src/$module/$filename"
    
    echo -e "$filename\t$relpath\t$currentfolder\t$namespace\t$module\t$suggestedpath" >> "$OUTPUT"
done

echo "Inventory generated: $OUTPUT"
echo ""
echo "Summary:"
echo "--------"

# Count by module
echo "Files by module:"
tail -n +2 "$OUTPUT" | cut -f5 | sort | uniq -c | while read count mod; do
    printf "  %-20s %3d files\n" "$mod" "$count"
done

echo ""
echo "Total files: $(tail -n +2 "$OUTPUT" | wc -l)"
