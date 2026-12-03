# text_tools_project

## Topic
**Cross-linguistic Development of MLU in English and Spanish Bilingual Children**

This project will examine how mean length of utterance (MLU) changes with age in English and Spanish

**Research Question**

How does the mean length of children's utterances change with age in the English and Spanish transcripts?

**Data**

The data come from the CHILDES FerFuLice corpus, which contains transcripts of two bilingual twins

his project focuses on transcripts from ages 3 to 6.

English transcripts: 78

Spanish transcripts: 32

Total transcripts: 110

Corpus: https://doi.org/10.21415/T52S3R

**Methodology**

**Data Cleaning**

The cleaning script:

1. Selects transcripts from ages 3 to 6.

2. Joins continuation lines.

3. Retains children's utterances, morphological annotations (%mor), and participant metadata.

4. Removes timestamps and selected transcription markers.

**Data Preprocessing**

The preprocessing script:

1. Identifies each child and extracts age information.

2. Excludes utterances containing unintelligible speech markers

3. Counts annotated word units and utterances.

4. Calculates MLUw by transcript and child.


**Data Analysis**

The analysis script calculates MLUw by language, age, and individual child. It also examines the distribution of transcripts across ages and languages.

**Morphological Analysis**

Three additional morphological features are examined using the %mor annotations:

1. Plural nouns

2. Finite past-tense verbs and auxiliaries

3. Gerunds and present participles

Frequencies are normalized per 1,000 words to account for differences in sample size


**Data Visualization**

R and ggplot2 are used to visualize MLUw development, data distribution, and morphological feature frequencies

**Preliminary Results**

Preliminary results show an overall increase in MLUw between ages 3 and 6 in both language

**Limitations**

The number of transcripts and utterances varies across languages and ages. Some transcripts also contain instances of code-switching.

This project calculates MLU in words rather than morphemes. The morphological analysis examines selected grammatical features rather than the total number of morphemes.
The findings are descriptive and cannot be generalized to all bilingual children.

