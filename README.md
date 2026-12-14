# Campaign Donations and Voter Support in the 2024 Election

## Data and Methods

For my project, I wanted to see if Trump received a higher share of votes in states where he received a higher share of campaign donations. I used data from my group's spreadsheet, which covers all 50 states. Our codebook lists the Federal Election Commission (FEC) as the source for both the [election results](https://www.fec.gov/introduction-campaign-finance/election-results-and-voting-information/) and [campaign donations](https://www.fec.gov/data/candidates/president/presidential-map/).

I measured Trump's donation share by dividing his donations by the combined donations for Trump and Harris and multiplying by 100. I calculated his vote share the same way using their vote totals. I used percentages rather than totals because states have different population sizes.

Only the data needed for these two variables are included in the CSV file. All 50 states had the necessary data, so none were removed. I used linear regression to examine the relationship between the two variables.

## How to Run the Analysis

Download the data.csv file and the R script from this repository. Save both files in the same folder on ELSA and set that folder as your working directory. Make sure the readr and psych packages are installed before running the script. The script produces descriptive statistics, regression results, a scatterplot, a residual plot, and a histogram.
