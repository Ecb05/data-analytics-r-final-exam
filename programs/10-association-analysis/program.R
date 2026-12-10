# Program 10: Association rule mining with Apriori on Groceries
# install.packages(c("arules", "arulesViz")) # Run once if needed
library(arules)
library(arulesViz)
data("Groceries")

cat("Dataset summary:\n"); print(summary(Groceries))
# Source-lab thresholds: support=0.001 and confidence=0.5.
rules <- apriori(Groceries, parameter = list(support = 0.001, confidence = 0.5))
cat("\nAssociation rule summary:\n"); summary(rules)
cat("\nFirst few rules:\n"); inspect(head(rules))

cat("\nRules sorted by confidence:\n")
inspect(head(sort(rules, by = "confidence"), 10))
cat("\nRules sorted by lift:\n")
inspect(head(sort(rules, by = "lift"), 10))

high_lift_rules <- subset(rules, lift > 2)
cat("\nNumber of rules with lift > 2:", length(high_lift_rules), "\n")
inspect(head(high_lift_rules, 10))

# Plot a manageable subset so that the plot remains readable.
plot(head(sort(rules, by = "lift"), 100), method = "grouped", control = list(k = 5))
