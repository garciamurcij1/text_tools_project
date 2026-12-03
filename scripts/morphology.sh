#!/bin/bash

# Create results directory
mkdir -p results

# Create CSV header
echo "Language,Age,Words,PluralNouns,PastVerbs,Gerunds,PluralRate,PastRate,GerundRate" > results/morphology.csv

# Analyze morphological features by language and age
for lang in eng spa
do
    for age in 3 4 5 6
    do
        awk -v lang="$lang" -v age="$age" '

        # Reset selection for each transcript
        FNR==1 {valid=0}

        # Select target children and exclude unintelligible utterances
        /^\*/ {
            valid = ($0 ~ /^\*(CHI|CHI2):/)
            if ($0 ~ /(^|[^[:alnum:]])(xxx|yyy|www)([^[:alnum:]]|$)/)
                valid=0
        }

        # Analyze morphological annotations
        /^%mor:/ && valid {
            for (i=2; i<=NF; i++) {
                if ($i ~ /[|]/ && $i !~ /^cm[|]/) {
                    words++

                    # Separate contractions and clitics
                    n=split($i, units, "~")

                    for (j=1; j<=n; j++) {

                        # Plural nouns
                        if (units[j] ~ /^noun[|]/ &&
                            units[j] ~ /-Plur(-|$)/)
                            plural++

                        # Finite past verbs and auxiliaries
                        if (units[j] ~ /^(verb|aux)[|]/ &&
                            units[j] ~ /-Fin-/ &&
                            (units[j] ~ /-Past(-|$)/ ||
                             units[j] ~ /-Fin-Ind-Imp(-|$)/))
                            past++

                        # Gerunds and present participles
                        if (units[j] ~ /^verb[|]/ &&
                            units[j] ~ /-(Ger|Part-Pres)(-|$)/)
                            gerund++
                    }
                }
            }
            valid=0
        }

        # Calculate normalized frequencies
        END {
            if (words>0)
                printf "%s,%d,%d,%d,%d,%d,%.4f,%.4f,%.4f\n",
                lang, age, words, plural, past, gerund,
                plural/words*1000,
                past/words*1000,
                gerund/words*1000
        }

        ' cleaned_data/${lang}_0${age}*.txt >> results/morphology.csv

    done
done

echo "Morphological analysis completed."
