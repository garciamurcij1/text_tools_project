#!/bin/bash

# Create results directory
mkdir -p results

# Calculate MLUw by age and language

awk -F, '
BEGIN {
    print "Language,Age,Utterances,Words,MLUw"
}
NR>1 {
    split($4, age, ";")
    key=$1 "," age[1]
    utterances[key]+=$5
    words[key]+=$6
}
END {
    for (key in utterances)
        printf "%s,%d,%d,%.4f\n", key,
        utterances[key], words[key],
        words[key]/utterances[key]
}
' results/mlu.csv > results/mlu_by_age.csv

# Sort results by language and age

(head -1 results/mlu_by_age.csv; tail -n +2 results/mlu_by_age.csv | sort) > results/mlu_by_age_sorted.csv

# Calculate MLUw by child, age and language

awk -F, '
BEGIN {
    print "Language,Child,Age,Utterances,Words,MLUw"
}

NR>1 {
    split($4, age, ";")
    key=$1 "," $3 "," age[1]
    utterances[key]+=$5
    words[key]+=$6
}
END {
    for (key in utterances)
        printf "%s,%d,%d,%.4f\n", key,
        utterances[key], words[key],
        words[key]/utterances[key]
}
' results/mlu.csv > results/mlu_by_child.csv

# Sort results by language, child and age

(head -1 results/mlu_by_child.csv; tail -n +2 results/mlu_by_child.csv | sort) > results/mlu_by_child_sorted.csv

# Count available transcripts by age and language

echo "Language,Age,Transcripts" > results/transcript_counts.csv

for lang in eng spa
do
    for age in 3 4 5 6
    do
        count=$(find "data/$lang" -maxdepth 1 -name "0${age}*.cha" | wc -l)
        echo "$lang,$age,$count" >> results/transcript_counts.csv
    done
done
# Calculate overall MLUw by language
awk -F, '
BEGIN {
    print "Language,Utterances,Words,MLUw"
}
NR>1 {
    utterances[$1]+=$5
    words[$1]+=$6
}
END {
    for (lang in utterances)
        printf "%s,%d,%d,%.4f\n",
        lang, utterances[lang], words[lang],
        words[lang]/utterances[lang]
}
' results/mlu.csv > results/mlu_overall.csv

echo "Data analysis completed."

