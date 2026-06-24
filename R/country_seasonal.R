###### country seasonal

seasonal_data <- seasonal_data %>%
  filter(!is.na(Squad)) %>%
  select(
    Season, Squad, W, D, L, `World Cup`
  )

write.csv(seasonal_data, file = "seasonal.csv", row.names = F)

team_history <- read.csv("team_history_data.csv")

team_wc_history <- team_history %>%
  select(
    Season, Squad, LgRank, MP, W,D, L, GF,GA,GD,Pts
  )

write.csv(team_wc_history, file = "team_wc_history.csv", row.names = F)

team_head_head <- read.csv("team_head_2_head.csv")
team_head_head$opponent <-  extract_country(team_head_head$Squad)



team_head_head %>%
  select(league,opponent, MP, W,D,L,GF,GA,GD,PPM) %>%
  write.csv(., file = "team_head_head.csv", row.names = F)


### world cup history data

sort(unique(team_wc_history$Season))


