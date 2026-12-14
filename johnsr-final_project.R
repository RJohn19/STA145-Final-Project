
# STA 145 Final Project
# Campaign donations and voter support

# Load packages
library(readr)
library(psych)

# Import data
data <- read_csv("data.csv")

# Review data
summary(data)

# Calculate donation share
data$trump_donation_share <- 
  (data$campaign_trump / (data$campaign_trump + data$campagin_harris)) * 100

# Calculate vote share
data$trump_vote_share <- 
  (data$amt_trump / (data$amt_trump + data$amt_harris)) * 100

# Descriptive statistics
describe(data$trump_donation_share)
describe(data$trump_vote_share)

# Linear regression
model <- lm(trump_vote_share ~ trump_donation_share, data = data)
summary(model)

# Scatterplot
plot(data$trump_donation_share, data$trump_vote_share,
     xlab = "Trump Donation Share (%)",
     ylab = "Trump Vote Share (%)",
     main = "Campaign Donations and Vote Share")

# Add quadrants
abline(v = mean(data$trump_donation_share))
abline(h = mean(data$trump_vote_share))

# Add regression line
abline(model)

# Residual plot
plot(predict(model), resid(model),
     xlab = "Predicted Vote Share (%)",
     ylab = "Residuals (Percentage Points)",
     main = "Residual Plot")

abline(h = 0)

# Histogram of residuals
hist(resid(model),
     main = "Distribution of Residuals",
     xlab = "Residuals (Percentage Points)")
