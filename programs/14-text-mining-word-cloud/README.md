# Program 14 - Text mining and word cloud visualization

## Aim
Perform text mining on a small collection of documents, calculate word frequencies after preprocessing, and visualize frequent words as a word cloud.

## Concepts involved
- **Text corpus:** a collection of text documents; `Corpus(VectorSource(text_data))` creates a corpus from character strings.
- **Text preprocessing:** normalize text before extracting term counts.
- **Lowercasing:** `content_transformer(tolower)` makes words case-consistent.
- **Punctuation and number removal:** `removePunctuation()` and `removeNumbers()` strip non-word tokens.
- **Stop words:** common words such as “is”, “and” and “the” are removed using `stopwords("en")`.
- **Whitespace cleanup:** `stripWhitespace()` removes repeated spaces.
- **Stemming:** `stemDocument()` reduces related word forms to a common stem.
- **Document-Term Matrix (DTM):** rows represent documents and columns represent terms; cells hold term frequencies/weights.
- **Word frequency:** because terms are columns, `colSums(as.matrix(dtm))` computes total frequency for each word across all documents.
- **Word cloud:** `wordcloud()` draws frequent words larger; `RColorBrewer` provides a palette.

## Libraries and installation
Run once:
```r
install.packages(c("tm", "wordcloud", "RColorBrewer", "SnowballC"))
```
Then load `tm`, `wordcloud`, `RColorBrewer`, and `SnowballC`. The source uses embedded sample text; no external text files are required.

## RStudio steps
1. Install packages once in the Console.
2. Open `program.R` and click **Source**.
3. Word frequencies print in the Console.
4. The word cloud appears in the **Plots** pane. Use **Zoom** to enlarge or **Export** to save it.

## Parameters to understand
- `min.freq = 1`: include every word with at least one occurrence.
- `scale = c(3, 0.5)`: largest and smallest font sizes.
- `colors = brewer.pal(8, "Dark2")`: choose an eight-colour palette.
- `random.order = FALSE`: place the most frequent words near the center first.
- `rot.per = 0.35`: fraction of words drawn vertically.

## Important source-PDF note
The PDF explicitly points out that in a Document-Term Matrix, rows are documents and columns are terms, so use `colSums(m)` (not `rowSums(m)`) to calculate aggregate word frequencies.

## Viva practice
1. What is a corpus? A collection of text documents.
2. What are stop words? Common words often removed because they provide little distinguishing information.
3. What is stemming? Reducing inflected/derived forms to a shared stem.
4. What is a DTM? A matrix with documents as rows and terms as columns.
5. Why use `colSums()`? Each term is represented by a column, so column sums give total term frequency across documents.
