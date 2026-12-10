# Program 10 - Association analysis and rule evaluation

## Aim
Mine association rules from the Groceries transactions dataset using the Apriori algorithm, inspect rules using confidence and lift, filter high-lift rules, and visualize a subset.

## Concepts involved
- **Market-basket analysis:** discovers items that frequently occur together in transactions.
- **Transaction data:** each record represents a basket/set of items.
- **Apriori algorithm:** generates frequent itemsets and association rules using minimum support and confidence thresholds.
- **Rule form:** `LHS => RHS` (if items on the left occur, items on the right may also occur).
- **Support:** proportion of transactions containing all items in the rule.
- **Confidence:** proportion of transactions containing LHS that also contain RHS; a conditional probability estimate.
- **Lift:** confidence divided by the baseline support of RHS. Lift above 1 indicates positive association relative to independence; the PDF filters lift above 2.
- **Rule inspection:** `inspect()` prints rules and metrics; `sort()` orders by a selected measure; `subset()` filters rules.
- **Visualization:** `arulesViz::plot()` displays a grouped view of selected rules.

## Libraries and installation
Run once:
```r
install.packages(c("arules", "arulesViz"))
```
Then load `library(arules)` and `library(arulesViz)`. `Groceries` is included in `arules`; no external file is needed.

## RStudio steps
1. Install the two packages once in the Console.
2. Open `program.R` and click **Source**.
3. The Console prints dataset summary, rule summary, top rules by confidence and lift, and rules with lift greater than 2.
4. View the grouped rule plot in the **Plots** pane.

## Evaluation / parameter meaning
The supplied lab uses `support = 0.001` and `confidence = 0.5`. Lowering thresholds can produce many more rules; raising them produces fewer, often more frequent/stronger rules. `lift > 2` selects rules whose co-occurrence is more than twice the independence baseline. These are rule-quality measures rather than classification accuracy: association mining is exploratory and does not have a single target-label accuracy score by default.

## Viva practice
1. What is association rule mining? Finding co-occurrence patterns and implication-like rules in transaction data.
2. Define support. Fraction of transactions that contain the itemset.
3. Define confidence. Fraction of transactions with LHS that also contain RHS.
4. What does lift = 1 mean? LHS and RHS co-occur at the rate expected under independence.
5. Why sort by confidence and lift? They rank rules by conditional reliability and strength over baseline, respectively.
