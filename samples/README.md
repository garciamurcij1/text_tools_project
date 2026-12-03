The data used in this project come from the CHILDES FerFuLice corpus.

The samples contain the first 40 lines of the original transcripts and the first 40 lines of the corresponding cleaned files.

After obtaining the original transcripts from CHILDES, place them in the corresponding data/eng/ and data/spa/ directories.

Run the cleaning script:

bash scripts/cleaning.sh

Generate the samples:

mkdir -p samples
head -40 data/eng/030023.cha > samples/eng_sample_input.cha
head -40 cleaned_data/eng_030023.txt > samples/eng_sample_cleaned.txt
head -40 data/spa/030024.cha > samples/spa_sample_input.cha
head -40 cleaned_data/spa_030024.txt > samples/spa_sample_cleaned.txt

Data Source

CHILDES – FerFuLice Corpus

https://doi.org/10.21415/T52S3R


