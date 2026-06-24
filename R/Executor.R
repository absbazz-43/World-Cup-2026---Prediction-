
source("~/Documents/wc_predictpr/R/functions.R")

# Load data with standardization
data <- load_wc_data_standardized()

# Get fixtures
fixtures <- data$team_fixtures %>%
  dplyr::filter(!is.na(second_team))

# Predict all group stage matches
predicted <- predict_all_matches(fixtures, data, verbose = TRUE)

# View results
View(predicted)
