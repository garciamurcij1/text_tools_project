#!/bin/bash

# Create results directory
mkdir -p results

# Create CSV header
echo "Language,Age,Words,PluralNouns,PastVerbs,Gerunds,PluralRate,PastRate,GerundRate" > results/morphology.csv

for lang in eng spa
do
    for age in 3 4 5 6
    do
        # Select valid morphological annotations
        awk '
        FNR==1 {valid=0}
        /^\*/ {
            valid = ($0 ~ /^\*(CHI|CHI2):/)
            if ($0 ~ /(^|[^[:alnum:]])(xxx|yyy|www)([^[:alnum:]]|$)/)
                valid=0
        }
        /^%mor:/ && valid {
            print
            valid=0
        }
        ' cleaned_data/${lang}_0${age}*.txt > results/mor_temp.txt

        # Extract word tokens
        tr ' \t' '\n' < results/mor_temp.txt |
        grep '|' |
        grep -v '^cm|' > results/words_temp.txt

        # Count words
        words=$(wc -l < results/words_temp.txt)

        # Separate contractions and clitics
        tr '~' '\n' < results/words_temp.txt > results/units_temp.txt

        # Count plural nouns
        plural=$(grep -E '^noun\|.*-Plur(-|$)' results/units_temp.txt | wc -l)

        # Count past verbs
        past=$(grep -E '^(verb|aux)\|' results/units_temp.txt |
        grep -- '-Fin-' |
        grep -E -- '-Past(-|$)|-Fin-Ind-Imp(-|$)' | wc -l)

        # Count gerunds and present participles
        gerund=$(grep -E '^verb\|.*-(Ger|Part-Pres)(-|$)' results/units_temp.txt | wc -l)

        # Calculate frequencies per 1000 words
        if [ "$words" -gt 0 ]
        then
            plural_rate=$(echo "$plural $words" | awk '{printf "%.4f", $1/$2*1000}')
            past_rate=$(echo "$past $words" | awk '{printf "%.4f", $1/$2*1000}')
            gerund_rate=$(echo "$gerund $words" | awk '{printf "%.4f", $1/$2*1000}')

            echo "$lang,$age,$words,$plural,$past,$gerund,$plural_rate,$past_rate,$gerund_rate" >> results/morphology.csv
        fi

    done
done

# Remove temporary files
rm results/mor_temp.txt results/words_temp.txt results/units_temp.txt

echo "Morphological analysis completed."
