library(rvest)

url = "https://sportstar.thehindu.com/football/fifa-world-cup/fifa-world-cup-2026-schedule-pdf-download-date-kick-off-timing-venue-soccer-wc-usa-canada-mexico/article71087421.ece"

fixtures <- read_html(url) %>%
  html_table(fill = TRUE)


fixtures <- as.data.frame(fixtures)

name <- fixtures[1,]
fixture <- fixtures[-1,]

names(fixture) = name
fixture


unique(fixture$Venue)


stadium_df <- data.frame(
  stadium = c(
    "Estadio Azteca",
    "Estadio Akron",
    "BMO Field",
    "SoFi Stadium",
    "Levi's Stadium",
    "MetLife Stadium",
    "Gillette Stadium",
    "BC Place",
    "NRG Stadium",
    "AT&T Stadium",
    "Lincoln Financial Field",
    "Estadio BBVA",
    "Mercedes-Benz Stadium",
    "Lumen Field",
    "Hard Rock Stadium",
    "Arrowhead Stadium"
  ),

  city = c(
    "Mexico City",
    "Guadalajara",
    "Toronto",
    "Los Angeles",
    "San Francisco Bay Area",
    "New Jersey",
    "Boston",
    "Vancouver",
    "Houston",
    "Dallas",
    "Philadelphia",
    "Monterrey",
    "Atlanta",
    "Seattle",
    "Miami",
    "Kansas City"
  ),

  country = c(
    "Mexico","Mexico","Canada","USA","USA","USA","USA","Canada",
    "USA","USA","USA","Mexico","USA","USA","USA","USA"
  ),

  elevation_m = c(
    2240, 1560, 76, 70, 10, 4, 50, 2, 15, 170, 12, 500, 320, 50, 2, 270
  ),

  avg_temp_c = c(
    16, 20, 9, 18, 15, 13, 10, 10, 21, 19, 13, 23, 18, 11, 26, 19
  ),

  avg_humidity_pct = c(
    60, 55, 70, 65, 70, 65, 75, 80, 75, 70, 70, 65, 65, 75, 78, 70
  )
)

stadium_df

country_climate <- data.frame(
  country = c(
    "Mexico","South Africa","Korea Republic","Czechia","Canada","Bosnia-Herzegovina",
    "Qatar","Switzerland","Brazil","Morocco","Haiti","Scotland","United States",
    "Paraguay","Australia","Türkiye","Germany","Curaçao","Côte d'Ivoire","Ecuador",
    "Netherlands","Japan","Sweden","Tunisia","Belgium","Egypt","IR Iran",
    "New Zealand","Spain","Cape Verde","Saudi Arabia","Uruguay","France","Senegal",
    "Iraq","Norway","Argentina","Algeria","Austria","Jordan","Portugal",
    "Congo DR","Uzbekistan","Colombia","England"
  ),

  avg_temp_c = c(
    16, 18, 12, 9, 6, 11,
    27, 8, 25, 20, 26, 8, 10,
    23, 21, 13, 10, 28, 27, 20,
    10, 14, 3, 21, 10, 22, 19,
    12, 15, 25, 28, 17, 12, 28,
    22, 2, 18, 22, 9, 21, 17,
    25, 14, 21, 10
  ),

  avg_humidity_pct = c(
    60, 65, 65, 70, 75, 75,
    55, 75, 78, 65, 80, 80, 70,
    70, 65, 70, 75, 80, 85, 75,
    80, 70, 75, 65, 75, 55, 60,
    80, 65, 75, 45, 70, 75, 85,
    55, 80, 70, 65, 75, 50, 70,
    80, 60, 75, 80
  )
)

country_climate


#write.csv(stadium_df, file ="stadium_info.csv",row.names = F)
#write.csv(country_climate, file = "country_climate.csv",row.names = F)

