# Load library
library(ggplot2)

# Import data
mlu_age <- read.csv("results/mlu_by_age_sorted.csv")
mlu_child <- read.csv("results/mlu_by_child_sorted.csv")
transcripts <- read.csv("results/transcript_counts.csv")

# Create graphs directory
dir.create("graphs", showWarnings = FALSE)

# Rename language labels
mlu_age$Language <- factor(mlu_age$Language,
                           levels = c("eng", "spa"),
                           labels = c("English", "Spanish"))

mlu_child$Language <- factor(mlu_child$Language,
                             levels = c("eng", "spa"),
                             labels = c("English", "Spanish"))

transcripts$Language <- factor(transcripts$Language,
                               levels = c("eng", "spa"),
                               labels = c("English", "Spanish"))

# Graph 1: Distribution of transcripts

graph1 <- ggplot(transcripts,
                 aes(x = factor(Age),
                     y = Transcripts,
                     fill = Language)) +
  geom_col(position = "dodge") +
  labs(title = "Distribution of Transcripts by Age and Language",
       x = "Age (years)",
       y = "Number of transcripts") +
  theme_minimal()

print(graph1)

# Save graph
ggsave("graphs/transcript_distribution.png",
       plot = graph1,
       width = 8,
       height = 5,
       dpi = 300)
list.files("graphs")

# Graph 2: MLUw development by age and language

graph2 <- ggplot(mlu_age,
                 aes(x = Age,
                     y = MLUw,
                     color = Language,
                     group = Language)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  scale_x_continuous(breaks = c(3, 4, 5, 6)) +
  labs(title = "MLUw Development by Age and Language",
       x = "Age (years)",
       y = "Mean Length of Utterance (words)") +
  theme_minimal()

print(graph2)

# Save graph

ggsave("graphs/mlu_by_age.png",
       plot = graph2,
       width = 8,
       height = 5,
       dpi = 300)

list.files("graphs")
# Graph 3: MLUw development by child and language

graph3 <- ggplot(mlu_child,
                 aes(x = Age,
                     y = MLUw,
                     color = Language,
                     group = Language)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  facet_wrap(~ Child) +
  scale_x_continuous(breaks = c(3, 4, 5, 6)) +
  labs(title = "MLUw Development by Child and Language",
       x = "Age (years)",
       y = "Mean Length of Utterance (words)") +
  theme_minimal()

print(graph3)

# Save graph

ggsave("graphs/mlu_by_child.png",
       plot = graph3,
       width = 10,
       height = 5,
       dpi = 300)
list.files("graphs")

# Graph 4: Distribution of utterances by age and language

graph4 <- ggplot(mlu_age,
                 aes(x = factor(Age),
                     y = Utterances,
                     fill = Language)) +
  geom_col(position = "dodge") +
  labs(title = "Distribution of Utterances by Age and Language",
       x = "Age (years)",
       y = "Number of utterances") +
  theme_minimal()

print(graph4)

# Save graph

ggsave("graphs/utterance_distribution.png",
       plot = graph4,
       width = 8,
       height = 5,
       dpi = 300)# Import morphological analysis results

morphology <- read.csv("results/morphology.csv")

morphology$Language <- factor(morphology$Language,
                              levels = c("eng", "spa"),
                              labels = c("English", "Spanish"))

head(morphology)
# Graph 4: Plural nouns by age and language

graph4 <- ggplot(morphology,
                 aes(x = Age,
                     y = PluralRate,
                     color = Language,
                     group = Language)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  scale_x_continuous(breaks = c(3, 4, 5, 6)) +
  labs(title = "Plural Noun Frequency by Age and Language",
       x = "Age (years)",
       y = "Frequency per 1,000 words") +
  theme_minimal()

print(graph4)

# Save graph

ggsave("graphs/plural_nouns.png",
       plot = graph4,
       width = 8,
       height = 5,
       dpi = 300)

# Graph 5: Finite past forms by age and language

graph5 <- ggplot(morphology,
                 aes(x = Age,
                     y = PastRate,
                     color = Language,
                     group = Language)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  scale_x_continuous(breaks = c(3, 4, 5, 6)) +
  labs(title = "Finite Past Form Frequency by Age and Language",
       x = "Age (years)",
       y = "Frequency per 1,000 words") +
  theme_minimal()

print(graph5)

# Save graph

ggsave("graphs/past_verbs.png",
       plot = graph5,
       width = 8,
       height = 5,
       dpi = 300)
# Graph 6: Gerunds and present participles by age and language

graph6 <- ggplot(morphology,
                 aes(x = Age,
                     y = GerundRate,
                     color = Language,
                     group = Language)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  scale_x_continuous(breaks = c(3, 4, 5, 6)) +
  labs(title = "Gerund and Present Participle Frequency",
       x = "Age (years)",
       y = "Frequency per 1,000 words") +
  theme_minimal()

print(graph6)

# Save graph

ggsave("graphs/gerunds.png",
       plot = graph6,
       width = 8,
       height = 5,
       dpi = 300)
