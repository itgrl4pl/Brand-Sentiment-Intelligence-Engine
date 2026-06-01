# Brand-Sentiment-Intelligence-Engine

## Executive Project Overview
This repository contains a specialized text mining and computational linguistics pipeline developed in R to analyze unstructured audience feedback. Utilizing a dataset of 100 structured movie reviews for the film *The Devil Wears Prada*, the system transforms qualitative text strings into high-value quantitative metrics. 

The pipeline handles tokenization, custom lexicon engineering, vocabulary filtration, sentiment modeling, and multi-dimensional emotion classification to track brand reception and viewer engagement.

---

## Analytical & Key Data Metrics
### 1. Data Cleaning & Tokenization Efficiency
* **Raw Processing Size:** The original 100 raw reviews mapped to **860 individual word tokens**.
* **ETL & Filtration:** Utilizing standard text lexicons paired with domain-specific keyword constraints (omitting recurring structural noise like *movie*, *film*, and *scene*), the system dropped noise vocabulary by approximately 60%.
* **Refined Baseline:** The post-clean processing framework successfully isolated **339 meaningful content tokens** across **270 completely unique words**.

### 2. Dual-Layer Sentiment Breakdown
* **Word-Level Sentiment Mapping:** Evaluating sentiment-bearing terms via the Bing lexicon identifies **109 active sentiment words** consisting of **64 positive tokens (58.7%)** and **45 negative tokens (41.3%)**.
* **Review-Level Polarity Shift:** Processing metrics at a holistic review level reveals a balanced audience reception baseline: **39.2% positive reviews**, **33% neutral reviews**, and **27.8% negative reviews**. 
* *Strategic Insight:* The variance highlights the analytical value of structural text parsing; mixed or highly descriptive reviews contain contrasting descriptors that flatten into neutral scores at an aggregate evaluation level but showcase intense specific feedback at a granular token level.

### 3. NRC Emotion Architecture
The dataset was cross-referenced with the NRC Emotion Lexicon, identifying **199 distinct emotion-bearing terms** spread across eight core emotional axes:
* **Anticipation (22.1%):** Heavily driven by audience engagement with the main character’s professional transformation arc and ongoing narrative tension.
* **Joy (18.1%) & Trust (17.1%):** Prompted by strong comedic pacing and the critical reception of high-performance acting (e.g., Meryl Streep's authoritative portrayal).
* **Negative Sentiments (28% Cumulative):** Low baseline tracking across Sadness (9.0%), Anger (9.0%), Fear (8.5%), and Disgust (8.5%) reflects focused character conflict (e.g., editorial workplace hostility) rather than actual viewer rejection of the film.

---

## Tech Stack & Advanced Engineering
* **Language Core:** R Environment
* **Primary Analytics Packages:** `tidyverse`, `dplyr`, `tidytext`
* **Data Visualizations:** `ggplot2` (Engineered bar charts and distribution tracking)
* **Visual Text Mapping:** `wordcloud`, `RColorBrewer`
* **Lexical Parsers:** Bing Sentiment Lexicon Mapping & NRC Emotion Lexicon Framework

---

## System Framework & Visual Assets

The R pipeline automatically executes data structuring, computes statistical layers, and exports four production-ready graphic representations into your root directory:

1. **`01_word_frequency.png`** – Horizontal bar plot documenting the top 15 most prominent word clusters (led distinctly by *fashion* and *comedy*).
2. **`02_sentiment.png`** – Comparative column chart profiling the polarity split between positive and negative vocabulary.
3. **`03_emotion.png`** – Ranked horizontal cascade tracking the density distribution of all 8 core emotional dimensions.
4. **`04_wordcloud.png`** – Scaled token cloud utilizing the `Dark2` color palette mapping textual frequency to font scaling.

---

## 🚀 How to Run the Analysis Pipeline

1. Clone this repository locally:
```bash
   git clone [https://github.com/yourusername/Brand-Sentiment-Intelligence-Engine.git](https://github.com/yourusername/Brand-Sentiment-Intelligence-Engine.git)
