#!/bin/bash

# Create results directory
mkdir -p results

# Create CSV header
echo "Language,Transcript,Child,Age,Utterances,Words,MLUw" > results/mlu.csv

# Process all cleaned transcripts
for file in cleaned_data/*.txt
do
    filename=$(basename "$file" .txt)
    lang=${filename%%_*}

    # Process each child separately
    for child in CHI CHI2
    do
        awk -v lang="$lang" -v child="$child" -v filename="$filename" '

        # Extract age from metadata
        /^@ID:/ {
            split($0, info, "|")
            if (info[3] == child)
                age = info[4]
        }

        # Identify the selected child
        /^\*/ {
            selected = ($0 ~ ("^\\*" child ":"))
            valid = selected
            if ($0 ~ /(^|[^[:alnum:]])(xxx|yyy|www)([^[:alnum:]]|$)/)
                valid = 0
        }

        # Count annotated lexical units
        /^%mor:/ && valid {
            count = 0

            for (i = 2; i <= NF; i++) {
                if ($i ~ /[|]/ && $i !~ /^cm[|]/)
                    count++
            }

            if (count > 0) {
                utterances++
                words += count
            }

            valid = 0
        }

        # Calculate preliminary MLUw
        END {
            if (utterances > 0)
                printf "%s,%s,%s,%s,%d,%d,%.4f\n",
                lang, filename, child, age,
                utterances, words, words/utterances
        }

        ' "$file" >> results/mlu.csv

    done
done

echo "Data preprocessing completed."

