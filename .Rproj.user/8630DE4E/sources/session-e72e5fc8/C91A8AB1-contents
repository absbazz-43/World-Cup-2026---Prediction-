library(rvest)
library(dplyr)
library(purrr)

url <- "https://www.givemesport.com/world-cup-teams-ranked-height-tallest-smallest-football-soccer/"

tables <- read_html(url) %>%
  html_table(fill = TRUE)

# Peek at column names across tables
map(tables, names)

fix_table <- function(df) {
  df %>%
    setNames(c("Rank", "Country", "Height"))
}

combined <- tables %>%
  map(fix_table) %>%
  bind_rows()

combined
