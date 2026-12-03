#!/bin/bash

# Create output directory
mkdir -p cleaned_data

# Process English and Spanish transcripts
for lang in eng spa
do
    # Select transcripts from ages 3 to 6
    for file in data/$lang/0[3-6]*.cha
    do
        filename=$(basename "$file" .cha)

        # Join continuation lines
        # Keep children's utterances and their morphological annotations
        awk '
        /^[ \t]/ {
            sub(/^[ \t]+/, "")
            line = line " " $0
            next
        }
        {
            if (NR > 1) print line
            line = $0
        }
        END { print line }
        ' "$file" |
        awk '
        /^\*/ {
            child = ($0 ~ /^\*(CHI|CHI2):/)
            if (child) print
            next
        }
        /^%mor:/ && child { print }
        /^@ID:/ { print }
        ' |
        sed -E 's/[[:cntrl:]]?[0-9]+_[0-9]+[[:cntrl:]]?//g' |
        sed -E 's/\[\^[^]]*\]//g' \
        > "cleaned_data/${lang}_${filename}.txt"

    done
done

echo "Data cleaning completed."

