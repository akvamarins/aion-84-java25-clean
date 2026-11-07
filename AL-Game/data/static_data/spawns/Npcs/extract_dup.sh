#!/bin/bash
cd "/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/spawns/Npcs"
FILE="800050000_Lakrum.xml"
REPORT="lakrum_duplicates_report.txt"

echo "=== Lakrum Duplicate Report ===" > "$REPORT"
echo "Date: $(date)" >> "$REPORT"
echo "" >> "$REPORT"

# Extract all npc_id values
grep -o 'npc_id="[0-9]*"' "$FILE" | sed 's/npc_id="//;s/"//' | sort | uniq -c | sort -rn | awk '$1 > 1' > /tmp/dups.txt

echo "Total spawn tags: $(grep -c 'npc_id=' $FILE)" >> "$REPORT"
echo "Unique npc_ids: $(grep -o 'npc_id="[0-9]*"' $FILE | sort -u | wc -l)" >> "$REPORT"
echo "Duplicate entries: $(wc -l < /tmp/dups.txt)" >> "$REPORT"
echo "" >> "$REPORT"
echo "All duplicates (count npc_id):" >> "$REPORT"
cat /tmp/dups.txt >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Custom IDs 900xxx, 800xxx, 830xxx duplicates ---" >> "$REPORT"
grep -o 'npc_id="[0-9]*"' "$FILE" | sed 's/npc_id="//;s/"//' | grep -E '^(900|800|830)' | sort | uniq -c | sort -rn | awk '$1 > 1' >> "$REPORT"
echo "" >> "$REPORT"

echo "--- All custom IDs present ---" >> "$REPORT"
grep -o 'npc_id="[0-9]*"' "$FILE" | sed 's/npc_id="//;s/"//' | grep -E '^(900|800|830)' | sort | uniq -c | sort -n >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Teleporter-like IDs 203xxx, 204xxx, 205xxx, 206xxx ---" >> "$REPORT"
grep -o 'npc_id="[0-9]*"' "$FILE" | sed 's/npc_id="//;s/"//' | grep -E '^(203|204|205|206)' | sort | uniq -c | sort -n >> "$REPORT"
echo "" >> "$REPORT"

echo "--- Detailed lines for duplicate custom/teleporter IDs ---" >> "$REPORT"
# Get list of duplicate IDs that match custom/teleporter patterns
grep -o 'npc_id="[0-9]*"' "$FILE" | sed 's/npc_id="//;s/"//' | sort | uniq -d > /tmp/dup_ids.txt
grep -E '^(900|800|830|203|204)' /tmp/dup_ids.txt > /tmp/dup_custom.txt
while read nid; do
  echo "" >> "$REPORT"
  echo "NPC $nid appears $(grep -c "npc_id=\"$nid\"" $FILE) times:" >> "$REPORT"
  grep -n "npc_id=\"$nid\"" "$FILE" >> "$REPORT"
done < /tmp/dup_custom.txt

echo "Report written to $REPORT"
cat "$REPORT"
