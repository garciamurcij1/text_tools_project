#!/bin/bash

mkdir -p results

# Calculate MLUw by language and age
echo "Language,Age,Utterances,Words,MLUw" > results/mlu_by_age_sorted.csv

awk -F, 'NR>1 {
    split($4, age, ";")
    key=$1 "," age[1]
    utterances[key]+=$5
    words[key]+=$6
}
END {
    for (key in utterances)
        printf "%s,%d,%d,%.4f\n", key, utterances[key],
        words[key], words[key]/utterances[key]
}' results/mlu.csv | sort >> results/mlu_by_age_sorted.csv


# Calculate MLUw by child, language and age
echo "Language,Child,Age,Utterances,Words,MLUw" > results/mlu_by_child_sorted.csv

awk -F, 'NR>1 {
    split($4, age, ";")
    key=$1 "," $3 "," age[1]
    utterances[key]+=$5
    words[key]+=$6
}
END {
    for (key in utterances)
        printf "%s,%d,%d,%.4f\n", key, utterances[key],
        words[key], words[key]/utterances[key]
}' results/mlu.csv | sort >> results/mlu_by_child_sorted.csv


# Count transcripts by language and age
echo "Language,Age,Transcripts" > results/transcript_counts.csv

for lang in eng spa
do
    for age in 3 4 5 6
    do
        count=$(ls data/$lang/0${age}*.cha | wc -l)
        echo "$lang,$age,$count" >> results/transcript_counts.csv
    done
done


# Calculate overall MLUw
echo "Language,Utterances,Words,MLUw" > results/mlu_overall.csv

awk -F, 'NR>1 {
    utterances[$1]+=$5
    words[$1]+=$6
}
END {
    for (lang in utterances)
        printf "%s,%d,%d,%.4f\n", lang, utterances[lang],
        words[lang], words[lang]/utterances[lang]
}' results/mlu.csv >> results/mlu_overall.csv

echo "Data analysis completed."
