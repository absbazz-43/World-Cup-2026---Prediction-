#### Read the data models
library(dplyr)
library(tidyverse)
library(stringr)

##################### Football data ####################
team_fixture <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_Team_Name_.csv")
team_ranks <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_ranks.csv")
team_players <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_players.csv")
team_information <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_country_.csv")
######################################################

############ data manipulation ###############
team_fixtures <- team_fixture %>%
  select(Group,Squad,Last.5) %>%
  mutate(
    Last.5 = str_replace_all(Last.5, "\n", ""),
    Last.5 = str_squish(Last.5)
  ) %>%
  separate(
    Last.5,
    into = c("Match1", "Match2", "Match3", "Match4", "Match5"),
    sep = "\\s+"
  ) %>%
  mutate(
    win_pct = (
      (Match1 == "W") +
        (Match2 == "W") +
        (Match3 == "W") +
        (Match4 == "W") +
        (Match5 == "W")
    ) / 5 * 100,

    draw_pct =  ((Match1 == "D") +
      (Match2 == "D") +
      (Match3 == "D") +
      (Match4 == "D") +
      (Match5 == "D")
  ) / 5 * 100,
    last_match = Match1
  ) %>%
  select(Group, Squad, win_pct,draw_pct,last_match)


### small functions ########
extract_country <- function(x) {
  sub("^[a-z]+\\s+", "", x)
}

country_map <- c(
  "Korea Republic" = "South Korea",
  "Bosnia-Herzegovina" = "Bosnia and Herzegovina",
  "IR Iran" = "Iran",
  "Congo DR" = "DR Congo"
)

team_fixtures <- team_fixtures %>%
  mutate(
    Country = recode(Country, !!!country_map)
  )


###########
team_fixtures$Country <- extract_country(team_fixtures$Squad)

team_fixtures

team_ranking <- team_ranks %>%
  select(Country,FIFA.Rank)

team_ranking <- add_row(
  team_ranks,
  Code = "Au",
  Country = "Austria",
  FIFA.Rank = 21
)

team_overview <-  team_ranking %>%
  left_join(team_fixtures %>%
              select(Group,Country, win_pct,draw_pct,last_match), by = "Country")

#####
