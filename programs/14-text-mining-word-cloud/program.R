# Program 14: Text mining and word cloud visualization
# install.packages(c("tm", "wordcloud", "RColorBrewer", "SnowballC")) # Run once if needed
library(tm)
library(wordcloud)
library(RColorBrewer)
library(SnowballC)

text_data <- c(
  "Data science is an important field of computer science",
  "Text mining is used to analyze large amounts of data",
  "Data analytics helps in understanding useful information",
  "Machine learning and data science are growing technologies",
  "Text mining helps extract meaningful information from documents"
)

corpus <- Corpus(VectorSource(text_data))
corpus <- tm_map(corpus, content_transformer(tolower))
corpus <- tm_map(corpus, removePunctuation)
corpus <- tm_map(corpus, removeNumbers)
corpus <- tm_map(corpus, removeWords, stopwords("en"))
corpus <- tm_map(corpus, stripWhitespace)
corpus <- tm_map(corpus, stemDocument)

dtm <- DocumentTermMatrix(corpus)
m <- as.matrix(dtm)
word_freqs <- sort(colSums(m), decreasing = TRUE)
word_freq_df <- data.frame(word = names(word_freqs), freq = as.numeric(word_freqs))
cat("Word frequencies:\n"); print(word_freq_df)

wordcloud(words = word_freq_df$word, freq = word_freq_df$freq,
          min.freq = 1, scale = c(3, 0.5),
          colors = brewer.pal(8, "Dark2"),
          random.order = FALSE, rot.per = 0.35)
