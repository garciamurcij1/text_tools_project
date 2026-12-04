#!/bin/bash

# Create output directory
mkdir -p cleaned_data

# Process English and Spanish transcripts
for lang in eng spa
do
    for file in data/$lang/0[3-6]*.cha
    do
        filename=$(basename "$file" .cha)

        # Join continuation lines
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
        END {print line}
        ' "$file" |

        # Select children and morphological annotations
        awk '
        /^\*/ {
            child = ($0 ~ /^\*(CHI|CHI2):/)
            if (child) print
        }
        /^%mor:/ && child {print}
        /^@ID:/ {print}
        ' |

        # Remove timestamps and comments
        sed -E \
        -e 's/[[:cntrl:]]?[0-9]+_[0-9]+[[:cntrl:]]?//g' \
        -e 's/\[\^[^]]*\]//g' \
        > "cleaned_data/${lang}_${filename}.txt"

    done
done

echo "Data cleaning completed."
