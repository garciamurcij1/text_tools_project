
#!/bin/bash

# Create results directory
mkdir -p results

# Create CSV header
echo "Language,Transcript,Child,Age,Utterances,Words,MLUw" > results/mlu.csv

# Process cleaned transcripts
for file in cleaned_data/*.txt
do
    filename=$(basename "$file" .txt)
    lang=$(echo "$filename" | cut -d_ -f1)

    for child in CHI CHI2
    do
        # Extract age
        age=$(grep '^@ID:' "$file" |
        grep -F "|$child|" |
        cut -d'|' -f4)

        # Select valid morphological annotations
        awk -v child="$child" '
        /^\*/ {
            valid = ($0 ~ ("^\\*" child ":"))
            if ($0 ~ /(^|[^[:alnum:]])(xxx|yyy|www)([^[:alnum:]]|$)/)
                valid=0
        }
        /^%mor:/ && valid {
            print
            valid=0
        }
        ' "$file" > results/mor_temp.txt

        # Count words per utterance
        awk '{
            count=0
            for (i=2; i<=NF; i++)
                if ($i ~ /[|]/ && $i !~ /^cm[|]/)
                    count++
            if (count>0)
                print count
        }' results/mor_temp.txt > results/counts_temp.txt

        # Count utterances
        utterances=$(wc -l < results/counts_temp.txt)

        # Count words
        words=$(awk '{sum+=$1} END {print sum+0}' results/counts_temp.txt)

        # Calculate MLUw
        if [ "$utterances" -gt 0 ]
        then
            mlu=$(echo "$words $utterances" |
            awk '{printf "%.4f", $1/$2}')

            echo "$lang,$filename,$child,$age,$utterances,$words,$mlu" >> results/mlu.csv
        fi

    done
done

# Remove temporary files
rm results/mor_temp.txt results/counts_temp.txt

echo "Data preprocessing completed."
