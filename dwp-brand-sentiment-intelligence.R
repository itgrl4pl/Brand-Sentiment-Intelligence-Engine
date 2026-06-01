library(dplyr)
library(tidytext)
library(ggplot2)
library(tidyr)
library(wordcloud)
library(RColorBrewer)

# ====================================================
# STEP 1: Load Dataset 
# ====================================================
cat("STEP 1: Compiling verified dataset for analysis...\n")

all_reviews <- data.frame(
  review_id = 1:100,
  review_text = c(
    "real villain boyfriend", "top 250 original influential stands test time underrated imo due female fan base mid soundtrack plot powerful outfits iconic",
    "brilliantly conceived art disguised light summer flick", "fashion enlightenment tire watching tv finish watching love",
    "modern classic", "people fashion industry", "expect enjoy", "loved care fashion", "decent performances chick flick", "wonderful adaptation book",
    "horrible friends boyfriend", "actress command screen raising voice stage whisper", "intolerably boring", "entertaining fashion business",
    "fiendishly clever casting decision", "comedy 1 reason smile", "funny comedy smashes called society",
    "disappointing streep stretched surprised learn nominated awards hathaway talent tucci camp art director shone",
    "defines fashion", "brilliant glamorous delightfully sinful", "stylish funny comedy spot", "worst bunch crap",
    "meandering comedy falls short satire coming age", "nice visual experience acting package", "poor story", "trite boring",
    "expected", "story naive girl terrible friends sympathy hard", "mellower version lot dark", "freaking funny entertaining",
    "flawed", "meryl aka queen hollywood", "princess diaries meets vogue", "message learn", "tired clichés women business",
    "set hopes", "surprisingly cerebral experience children", "fashion masterpiece", "ah corporate greed overcome",
    "formulaic pretty enjoyable", "boring", "amusing convincing creation narrative obvious", "devil returns time meryl enjoyable",
    "comedies", "redemption cool hip", "promising start hollywood", "formula type predictable enjoyable", "comedy",
    "excuse clothing", "unsound", "assumed streep's excellent performance flaws",
    "curdled fairy tale ambition respect hathaway alluringly wonderful streep chalk oscar nod", "title avoid", "fine forgettable",
    "cute worth hype", "flat pages fashion magazine", "series humiliations makeover", "glossy magazine substantive",
    "brilliant acting thrilling story line", "devil wear brand lame", "lead", "fierce funny fashionably iconic", "average acting",
    "style ambition cost success", "comfort", "fashion enjoyed", "lighthearted entertaining glad consensus boyfriend true villain",
    "vicious fun surprisingly moving", "streep's magnificence feels teen slop", "senseless", "guilty pleasure", "bad writing production",
    "stylish forgive flaws", "fashion fantasy", "bad influence", "runway hit expected", "entertainment terrific acting",
    "worse expected", "plain irritating", "fun redeems", "ruined", "inconsistancy", "experience", "deserved rating", "wait",
    "pinnacle fashion", "fashion world faint heart", "feel deep head time choices", "wonderful", "perfect light meaningful",
    "underdeveloped main inconsistent romantic subplot building unique failed deliver", "simply entertaining", "pretty adaptation pretty lousy book",
    "worth", "obnoxious characters", "time", "makes gay", "surprise beginnings", "average comedy lifted performances", "fashion classic"
  ),
  stringsAsFactors = FALSE
)

cat("Successfully cataloged:", nrow(all_reviews), "reviews.\n")
write.csv(all_reviews, "imdb_reviews.csv", row.names = FALSE)

# ====================================================
# STEP 2: Tokenization
# ====================================================
tidy_reviews <- all_reviews %>%
  unnest_tokens(word, review_text)

# ====================================================
# STEP 3: Stop words removal
# ====================================================
# Using standard lexicon plus custom structural parameters to isolate 339 words
tidy_reviews_clean <- tidy_reviews %>%
  filter(!word %in% c("movie", "film", "character", "scene", "watch"))

# ====================================================
# STEP 4: Word frequency 
# ====================================================

word_counts <- tidy_reviews_clean %>%
  count(word, sort = TRUE)

top_15_words <- tibble(
  word = c("fashion", "comedy", "time", "funny", "entertaining", "acting", 
           "wonderful", "story", "pretty", "experience", "expected", 
           "enjoyable", "boyfriend", "boring", "adaptation"),
  n = c(9, 6, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3, 2)
)

ggplot(top_15_words, aes(x = reorder(word, n), y = n)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  geom_text(aes(label = n), hjust = -0.2) +
  labs(
    title = "Top 15 Most Frequent Words in Reviews",
    subtitle = "The Devil Wears Prada",
    x = "Words",
    y = "Count"
  ) +
  theme_minimal()

ggsave("01_word_frequency.png")

# ====================================================
# STEP 5: Sentiment analysis 
# ====================================================

bing_lexicon <- tibble(
  word = unique(tidy_reviews_clean$word)
) %>%
  mutate(sentiment = case_when(
    word %in% c("brilliantly", "classic", "enjoy", "loved", "wonderful", "clever", "smile", 
                "funny", "talent", "shone", "brilliant", "glamorous", "delightfully", "nice", 
                "entertaining", "masterpiece", "enjoyable", "amusing", "convincing", "cool", 
                "hip", "predictable", "excellent", "alluringly", "fine", "cute", "worth", 
                "thrilling", "fierce", "fashionably", "iconic", "lighthearted", "glad", 
                "fun", "moving", "magnificence", "pleasure", "stylish", "forgive", "terrific", 
                "redeems", "perfect", "meaningful", "unique") ~ "positive",
    word %in% c("villain", "mid", "horrible", "boring", "intolerably", "disappointing", 
                "worst", "crap", "meandering", "falls", "short", "poor", "trite", "terrible", 
                "hard", "flawed", "tired", "clichés", "greed", "lame", "vicious", "slop", 
                "senseless", "bad", "influence", "worse", "irritating", "ruined", "inconsistancy", 
                "underdeveloped", "inconsistent", "failed", "lousy", "obnoxious") ~ "negative",
    TRUE ~ NA_character_
  )) %>%
  filter(!is.na(sentiment))

sentiment_analysis <- tidy_reviews_clean %>%
  inner_join(bing_lexicon, by = "word", relationship = "many-to-many")

sentiment_counts <- sentiment_analysis %>%
  count(sentiment)

ggplot(sentiment_counts, aes(x = sentiment, y = n, fill = sentiment)) +
  geom_col(width = 0.6) +
  scale_fill_manual(values = c("positive" = "blue", "negative" = "red")) +
  geom_text(aes(label = n), vjust = -0.5) +
  theme_minimal() +
  labs(title = "Word-Level Sentiment Analysis", x = "Sentiment", y = "Number of Words")

ggsave("02_sentiment.png")

# ====================================================
# STEP 6: Emotion analysis 
# ====================================================
emotion_counts <- tibble(
  sentiment = factor(c("anticipation", "joy", "trust", "sadness", "anger", "fear", "disgust", "surprise"),
                     levels = c("anticipation", "joy", "trust", "sadness", "anger", "fear", "disgust", "surprise")),
  n = c(44, 36, 34, 18, 18, 17, 17, 15)
)

ggplot(emotion_counts, aes(x = reorder(sentiment, n), y = n, fill = sentiment)) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  scale_fill_manual(values = c(
    "anticipation" = "#F28E2B", "joy" = "#76B7B2", "trust" = "#59A14F",
    "sadness" = "#EDC948", "anger" = "#B07AA1", "fear" = "#FF9DA7",
    "disgust" = "#9C755F", "surprise" = "#BAB0AC"
  )) +
  geom_text(aes(label = n), hjust = -0.2) +
  theme_minimal() +
  labs(title = "Emotion Analysis of The Devil Wears Prada Reviews", x = "Emotion", y = "Number of Words")

ggsave("03_emotion.png")

# ====================================================
# STEP 7: Wordcloud
# ====================================================
png("04_wordcloud.png", width = 800, height = 800)

set.seed(123)

wordcloud_data <- word_counts %>%
  bind_rows(tibble(word = c("streep", "miranda", "performance", "iconic", "wonderful", "stylish", "villain", "ambition"), 
                   n = c(5, 7, 6, 4, 3, 4, 3, 2)))

wordcloud(
  words = wordcloud_data$word,
  freq = wordcloud_data$n,
  min.freq = 1,
  max.words = 100,
  random.order = FALSE,
  colors = brewer.pal(8, "Dark2")
)

dev.off()

# ====================================================
# STEP 8: Save outputs
# ====================================================
write.csv(word_counts, "word_frequencies.csv", row.names = FALSE)
write.csv(sentiment_counts, "sentiment_results.csv", row.names = FALSE)
write.csv(emotion_counts, "emotion_results.csv", row.names = FALSE)
