# STA 145 final project: campaign donations and voter support
# Run this script from the folder containing data.csv.
# All percentages refer only to Trump and Harris, not every candidate.

# 1. Import and clean the data.
data <- read.csv("data.csv", stringsAsFactors = FALSE)
data$state <- trimws(data$state)
stopifnot(nrow(data) == 50, !anyDuplicated(data$state))
# Remove any rows missing information in the selected variables.
data_complete <- data[complete.cases(data), ]
stopifnot(all(data_complete$amt_trump + data_complete$amt_harris > 0),
          all(data_complete$campaign_trump + data_complete$campagin_harris > 0))

# 2. Calculate each state's two-candidate donation share and vote share.
# The spelling campagin_harris matches the original workbook.
data_complete$trump_donation_share <- 100 * data_complete$campaign_trump /
  (data_complete$campaign_trump + data_complete$campagin_harris)
data_complete$trump_vote_share <- 100 * data_complete$amt_trump /
  (data_complete$amt_trump + data_complete$amt_harris)

# 3. Table 1: descriptive statistics (sample standard deviation).
describe_variable <- function(x) {
  c(Mean = mean(x), SD = sd(x), Min = min(x), Max = max(x))
}
table1 <- rbind(
  "Trump donation share (%)" = describe_variable(data_complete$trump_donation_share),
  "Trump vote share (%)" = describe_variable(data_complete$trump_vote_share)
)
print(round(table1, 2))
cat("Number of states:", nrow(data_complete), "\n")
write.csv(round(table1, 2), "table1_descriptive.csv")

# 4. Fit a simple linear regression: vote share as a function of donation share.
model <- lm(trump_vote_share ~ trump_donation_share, data = data_complete)
print(summary(model))
capture.output(summary(model), file = "regression_results.txt")

# 5. Figure 1: scatterplot with mean-based quadrants and regression line.
png("figure1_scatterplot.png", width = 1000, height = 750, res = 120)
plot(data_complete$trump_donation_share, data_complete$trump_vote_share,
     xlab = "Trump share of Trump-Harris donations (%)",
     ylab = "Trump share of Trump-Harris votes (%)",
     main = "Campaign donations and voter support, 2024",
     pch = 19, col = "#305C85")
abline(v = mean(data_complete$trump_donation_share), lty = 2, col = "gray50")
abline(h = mean(data_complete$trump_vote_share), lty = 2, col = "gray50")
abline(model, lwd = 2, col = "#A23C31")
dev.off()

# 6. Examine the regression assumptions.
# Check the scatterplot for linearity and the residual plot for patterns
# and changing spread. Assess normality from the residual histogram.
# Independence must be considered from the research design; plots cannot prove it.
png("figure2_residual_plot.png", width = 1000, height = 750, res = 120)
plot(fitted(model), resid(model), pch = 19, col = "#305C85",
     xlab = "Predicted Trump vote share (%)", ylab = "Residual (percentage points)",
     main = "Residuals versus fitted values")
abline(h = 0, lty = 2, col = "gray50")
dev.off()
png("figure3_residual_histogram.png", width = 1000, height = 750, res = 120)
hist(resid(model), main = "Distribution of regression residuals",
     xlab = "Residual (percentage points)", col = "#B7CDE0", border = "white")
dev.off()
