# ================================================================
# FIXED: ROBUST TEAM NAME STANDARDIZATION
# ================================================================

#' Create a comprehensive team name mapping
create_team_name_map <- function() {
  list(
    # Standard name mappings for World Cup teams
    "South Africa" = c("South Africa", "South Afrcia", "za", "south-africa", "south africa"),
    "South Korea" = c("South Korea", "Korea Republic", "south-korea", "korea republic", "kr", "south-korea"),
    "Côte d'Ivoire" = c("Côte d'Ivoire", "Ivory Coast", "cote", "côte d'ivoire", "cote d'ivoire", "ci"),
    "Korea Republic" = c("Korea Republic", "South Korea", "south-korea", "kr"),
    "Congo DR" = c("Congo DR", "DR Congo", "congo", "congo dr", "cd"),
    "Czechia" = c("Czechia", "Czech Republic", "cez", "cz"),
    "Curaçao" = c("Curaçao", "Curacao", "curaco", "cw", "cuaraco"),
    "Türkiye" = c("Türkiye", "Turkey", "turkey", "tr"),
    "Netherlands" = c("Netherlands", "netherland", "nl"),
    "Portugal" = c("Portugal", "pt"),
    "England" = c("England", "england", "en"),
    "France" = c("France", "fr"),
    "Spain" = c("Spain", "es"),
    "Germany" = c("Germany", "West Germany", "de"),
    "Argentina" = c("Argentina", "ar"),
    "Brazil" = c("Brazil", "br"),
    "Uruguay" = c("Uruguay", "uruguye", "uy"),
    "Mexico" = c("Mexico", "mx", "mexico"),
    "United States" = c("United States", "USA", "us", "usa"),
    "Canada" = c("Canada", "ca"),
    "Australia" = c("Australia", "au"),
    "Japan" = c("Japan", "jp"),
    "Morocco" = c("Morocco", "ma"),
    "Senegal" = c("Senegal", "sn"),
    "Belgium" = c("Belgium", "be"),
    "Croatia" = c("Croatia", "crotia", "hr"),
    "Colombia" = c("Colombia", "co"),
    "Switzerland" = c("Switzerland", "Switz", "switz", "ch"),
    "Algeria" = c("Algeria", "dz"),
    "Egypt" = c("Egypt", "eg"),
    "Ghana" = c("Ghana", "gh"),
    "Tunisia" = c("Tunisia", "tn"),
    "Sweden" = c("Sweden", "se"),
    "Norway" = c("Norway", "no"),
    "Scotland" = c("Scotland", "sct"),
    "Paraguay" = c("Paraguay", "paragua", "py"),
    "Ecuador" = c("Ecuador", "ec", "ecuedor"),
    "Iran" = c("Iran", "IR Iran", "ir"),
    "Iraq" = c("Iraq", "iq"),
    "Panama" = c("Panama", "pa"),
    "Qatar" = c("Qatar", "qa"),
    "Saudi Arabia" = c("Saudi Arabia", "saudi", "sa"),
    "Jordan" = c("Jordan", "jo"),
    "Haiti" = c("Haiti", "ht"),
    "Bosnia and Herzegovina" = c("Bosnia and Herzegovina", "Bosnia", "Bosnia-Herzegovina", "ba"),
    "Cape Verde" = c("Cape Verde", "Cape Verde", "Capeverde", "cv"),
    "New Zealand" = c("New Zealand", "newzeland", "nz"),
    "Uzbekistan" = c("Uzbekistan", "uz"),
    "Austria" = c("Austria", "at"),
    "IR Iran" = c("IR Iran", "Iran", "ir"),
    "Algeria" = c("Algeria", "algeria", "dz"),
    "Australia" = c("Australia", "australia", "au"),
    "Austria" = c("Austria", "austria", "at"),
    "Belgium" = c("Belgium", "belgium", "be"),
    "Brazil" = c("Brazil", "brazil", "br"),
    "Canada" = c("Canada", "canada", "ca"),
    "Colombia" = c("Colombia", "colombia", "co"),
    "Croatia" = c("Croatia", "croatia", "crotia", "hr"),
    "Ecuador" = c("Ecuador", "ecuador", "ecuedor", "ec"),
    "Egypt" = c("Egypt", "egypt", "eg"),
    "England" = c("England", "england", "en"),
    "France" = c("France", "france", "fr"),
    "Germany" = c("Germany", "germany", "de"),
    "Ghana" = c("Ghana", "ghana", "gh"),
    "Iran" = c("Iran", "iran", "ir"),
    "Japan" = c("Japan", "japan", "jp"),
    "Mexico" = c("Mexico", "mexico", "mx"),
    "Morocco" = c("Morocco", "morocco", "ma"),
    "Netherlands" = c("Netherlands", "netherlands", "netherland", "nl"),
    "Nigeria" = c("Nigeria", "nigeria", "ng"),
    "Paraguay" = c("Paraguay", "paraguay", "paragua", "py"),
    "Portugal" = c("Portugal", "portugal", "pt"),
    "Qatar" = c("Qatar", "qatar", "qa"),
    "Saudi Arabia" = c("Saudi Arabia", "saudi arabia", "saudi", "sa"),
    "Scotland" = c("Scotland", "scotland", "sct"),
    "Senegal" = c("Senegal", "senegal", "sn"),
    "South Africa" = c("South Africa", "south africa", "south-africa", "za"),
    "South Korea" = c("South Korea", "south korea", "south-korea", "kr"),
    "Spain" = c("Spain", "spain", "es"),
    "Sweden" = c("Sweden", "sweden", "se"),
    "Switzerland" = c("Switzerland", "switzerland", "switz", "ch"),
    "Tunisia" = c("Tunisia", "tunisia", "tn"),
    "Türkiye" = c("Türkiye", "turkey", "turkiye", "tr"),
    "United States" = c("United States", "united states", "usa", "us"),
    "Uruguay" = c("Uruguay", "uruguay", "uruguye", "uy")
  )
}

#' Standardize team name with robust handling
standardize_team_name <- function(name, name_map = NULL) {
  # Handle NULL, NA, empty strings
  if (is.null(name) || is.na(name) || name == "" || name == "NA" || name == "NULL") {
    return(NA_character_)
  }

  # If name_map not provided, create it
  if (is.null(name_map)) {
    name_map <- create_team_name_map()
  }

  # Trim and convert to string
  name_clean <- str_trim(as.character(name))

  # If it's already a standard name, return it
  if (name_clean %in% names(name_map)) {
    return(name_clean)
  }

  # Try case-insensitive matching with standard names
  name_lower <- tolower(name_clean)
  for (standard in names(name_map)) {
    if (tolower(standard) == name_lower) {
      return(standard)
    }
  }

  # Check if name is in any of the variations
  for (standard in names(name_map)) {
    variations <- name_map[[standard]]
    variations_lower <- tolower(variations)
    if (name_lower %in% variations_lower) {
      return(standard)
    }
  }

  # If no match found, return original (but clean it up)
  return(name_clean)
}

#' Standardize team names in a dataframe column with robust handling
standardize_team_column <- function(df, col_name, name_map = NULL) {
  if (is.null(name_map)) {
    name_map <- create_team_name_map()
  }

  # Check if column exists
  if (!col_name %in% names(df)) {
    return(df)
  }

  # Apply standardization with error handling
  df %>%
    mutate(
      !!col_name := sapply(!!sym(col_name), function(x) {
        result <- tryCatch({
          standardize_team_name(x, name_map)
        }, error = function(e) {
          # If error, return original value
          return(as.character(x))
        })
        # If result is NULL or NA, return original
        if (is.null(result) || is.na(result)) {
          return(as.character(x))
        }
        return(result)
      })
    )
}

# ================================================================
# FIXED: LOAD DATA WITH ROBUST STANDARDIZATION
# ================================================================

load_wc_data_standardized <- function(data_dir = "~/Documents/wc_predictpr/Processed_data/") {
  # Load all data
  cat("Loading data files...\n")
  data <- list(
    team_data = read.csv(file.path(data_dir, "team_processed.csv")),
    team_wc_history = read.csv(file.path(data_dir, "team_wc_history.csv")),
    team_recent_form = read.csv(file.path(data_dir, "team_recent_form.csv")),
    team_head_head = read.csv(file.path(data_dir, "team_head_head.csv")),
    team_seasonal = read.csv(file.path(data_dir, "seasonal.csv")),
    team_players = read.csv(file.path(data_dir, "team_players.csv")),
    team_fixtures = read.csv(file.path(data_dir, "fixtures.csv")),
    stadium = read.csv(file.path(data_dir, "stadium_info.csv")),
    country_climate = read.csv(file.path(data_dir, "country_climate.csv"))
  )

  cat("Standardizing team names...\n")

  # Create name map
  name_map <- create_team_name_map()

  # Standardize team names in all datasets with robust handling
  data$team_data <- standardize_team_column(data$team_data, "Country", name_map)
  data$team_wc_history <- standardize_team_column(data$team_wc_history, "Squad", name_map)
  data$team_recent_form <- standardize_team_column(data$team_recent_form, "league", name_map)
  data$team_head_head <- standardize_team_column(data$team_head_head, "league", name_map)
  data$team_head_head <- standardize_team_column(data$team_head_head, "opponent", name_map)
  data$team_seasonal <- standardize_team_column(data$team_seasonal, "Squad", name_map)
  data$team_players <- standardize_team_column(data$team_players, "Country", name_map)
  data$country_climate <- standardize_team_column(data$country_climate, "country", name_map)

  # Handle fixtures separately
  if ("Match" %in% names(data$team_fixtures)) {
    if (!"first_team" %in% names(data$team_fixtures)) {
      data$team_fixtures <- data$team_fixtures %>%
        separate(Match, into = c("first_team", "second_team"), sep = " v/s ", fill = "right")
    }
  }

  # Standardize fixture team names
  if ("first_team" %in% names(data$team_fixtures)) {
    data$team_fixtures <- standardize_team_column(data$team_fixtures, "first_team", name_map)
    data$team_fixtures <- standardize_team_column(data$team_fixtures, "second_team", name_map)
  }

  cat("Data loading complete!\n")
  return(data)
}

# ================================================================
# FIXED: EXTRACT TEAM FEATURES
# ================================================================

extract_team_features <- function(team_name, data) {

  # Standardize the team name
  name_map <- create_team_name_map()
  team_name_std <- standardize_team_name(team_name, name_map)

  if (is.na(team_name_std)) {
    warning(paste("Could not standardize team name:", team_name))
    return(NULL)
  }

  # Find team in data using standardized name
  team_info <- data$team_data %>%
    filter(Country == team_name_std)

  if (nrow(team_info) == 0) {
    warning(paste("No team data found for", team_name_std))
    return(NULL)
  }

  # Join with climate data if available
  if ("country_climate" %in% names(data) && nrow(data$country_climate) > 0) {
    team_info <- team_info %>%
      left_join(data$country_climate, by = c("Country" = "country"))
  }

  # World Cup history features
  wc_data <- data$team_wc_history %>%
    filter(Squad == team_name_std)

  if (nrow(wc_data) > 0) {
    wc_features <- wc_data %>%
      summarise(
        total_tournaments = n_distinct(Season),
        total_matches = sum(MP, na.rm = TRUE),
        total_wins = sum(W, na.rm = TRUE),
        total_draws = sum(D, na.rm = TRUE),
        total_losses = sum(L, na.rm = TRUE),
        goals_for = sum(GF, na.rm = TRUE),
        goals_against = sum(GA, na.rm = TRUE),
        goal_diff = sum(GD, na.rm = TRUE),
        total_points = sum(Pts, na.rm = TRUE),
        avg_points_per_tournament = mean(Pts, na.rm = TRUE),
        avg_goals_for = mean(GF, na.rm = TRUE),
        avg_goals_against = mean(GA, na.rm = TRUE),
        win_rate = sum(W, na.rm = TRUE) / max(sum(MP, na.rm = TRUE), 1),
        draw_rate = sum(D, na.rm = TRUE) / max(sum(MP, na.rm = TRUE), 1),
        loss_rate = sum(L, na.rm = TRUE) / max(sum(MP, na.rm = TRUE), 1),
        consistency_pts = sd(Pts, na.rm = TRUE),
        attack_strength = sum(GF, na.rm = TRUE) / max(sum(MP, na.rm = TRUE), 1),
        defense_weakness = sum(GA, na.rm = TRUE) / max(sum(MP, na.rm = TRUE), 1),
        net_strength = (sum(GF, na.rm = TRUE) - sum(GA, na.rm = TRUE)) / max(sum(MP, na.rm = TRUE), 1),
        experience = n_distinct(Season),
        knockout_appearances = sum(LgRank %in% c("R16", "QF", "SF", "F"), na.rm = TRUE),
        group_stage_failures = sum(LgRank == "GR", na.rm = TRUE),
        best_points = max(Pts, na.rm = TRUE),
        worst_points = min(Pts, na.rm = TRUE),
        best_goal_diff = max(GD, na.rm = TRUE),
        worst_goal_diff = min(GD, na.rm = TRUE)
      )
  } else {
    wc_features <- tibble(
      total_tournaments = 0,
      total_matches = 0,
      total_wins = 0,
      total_draws = 0,
      total_losses = 0,
      goals_for = 0,
      goals_against = 0,
      goal_diff = 0,
      total_points = 0,
      avg_points_per_tournament = 0,
      avg_goals_for = 0,
      avg_goals_against = 0,
      win_rate = 0.5,
      draw_rate = 0.3,
      loss_rate = 0.3,
      consistency_pts = 0,
      attack_strength = 1,
      defense_weakness = 1,
      net_strength = 0,
      experience = 0,
      knockout_appearances = 0,
      group_stage_failures = 0,
      best_points = 0,
      worst_points = 0,
      best_goal_diff = 0,
      worst_goal_diff = 0
    )
  }

  # Recent form summary - FIXED: Handle standardization without mutate issues
  team_data_subset <- data$team_data %>%
    dplyr::select(Country, FIFA.Rank, Avg.Overall, win_pct)

  # First, standardize the league names in a separate step
  recent_data <- data$team_recent_form %>%
    mutate(
      league_std = sapply(league, function(x) {
        std <- tryCatch({
          standardize_team_name(x, name_map)
        }, error = function(e) {
          return(as.character(x))
        })
        if (is.null(std) || is.na(std)) return(as.character(x))
        return(std)
      }),
      Opponent_clean = sapply(Opponent, function(x) {
        cleaned <- extract_country(x)
        std <- tryCatch({
          standardize_team_name(cleaned, name_map)
        }, error = function(e) {
          return(cleaned)
        })
        if (is.null(std) || is.na(std)) return(cleaned)
        return(std)
      }),
      GF = as.numeric(as.character(GF)),
      GA = as.numeric(as.character(GA)),
      win = as.integer(Result == "W"),
      draw = as.integer(Result == "D"),
      loss = as.integer(Result == "L"),
      home = as.integer(Venue == "Home")
    ) %>%
    filter(league_std == team_name_std) %>%
    left_join(team_data_subset, by = c("Opponent_clean" = "Country")) %>%
    rename(
      opp_rank = FIFA.Rank,
      opp_strength = Avg.Overall,
      opp_win_pct = win_pct
    ) %>%
    mutate(opponent_qualified = as.integer(!is.na(opp_rank)))

  if (nrow(recent_data) > 0) {
    recent_form <- recent_data %>%
      summarise(
        matches = n(),
        wins = sum(win, na.rm = TRUE),
        draws = sum(draw, na.rm = TRUE),
        losses = sum(loss, na.rm = TRUE),
        win_rate_recent = mean(win, na.rm = TRUE),
        goals_for_recent = sum(GF, na.rm = TRUE),
        goals_against_recent = sum(GA, na.rm = TRUE),
        goal_diff_recent = sum(GF - GA, na.rm = TRUE),
        avg_goals_for = mean(GF, na.rm = TRUE),
        avg_goals_against = mean(GA, na.rm = TRUE),
        home_win_rate = ifelse(sum(home == 1) > 0, mean(win[home == 1], na.rm = TRUE), 0.5),
        away_win_rate = ifelse(sum(home == 0) > 0, mean(win[home == 0], na.rm = TRUE), 0.5),
        avg_opponent_rank = mean(opp_rank, na.rm = TRUE),
        avg_opponent_strength = mean(opp_strength, na.rm = TRUE),
        avg_opponent_win_pct = mean(opp_win_pct, na.rm = TRUE),
        tough_matches = sum(opp_rank <= 20, na.rm = TRUE),
        matches_vs_unqualified = sum(opponent_qualified == 0, na.rm = TRUE),
        win_rate_vs_qualified = ifelse(sum(opponent_qualified == 1) > 0,
                                       mean(win[opponent_qualified == 1], na.rm = TRUE), 0.5),
        last_3_win_rate = mean(head(win, 3), na.rm = TRUE),
        goal_consistency = sd(GF, na.rm = TRUE)
      )
  } else {
    recent_form <- tibble(
      matches = 0,
      wins = 0,
      draws = 0,
      losses = 0,
      win_rate_recent = 0.5,
      goals_for_recent = 0,
      goals_against_recent = 0,
      goal_diff_recent = 0,
      avg_goals_for = 1,
      avg_goals_against = 1,
      home_win_rate = 0.5,
      away_win_rate = 0.5,
      avg_opponent_rank = 50,
      avg_opponent_strength = 50,
      avg_opponent_win_pct = 0.4,
      tough_matches = 0,
      matches_vs_unqualified = 0,
      win_rate_vs_qualified = 0.5,
      last_3_win_rate = 0.5,
      goal_consistency = 1
    )
  }

  # Seasonal features
  seasonal_features <- create_seasonal_features(data$team_seasonal, team_name_std)

  list(
    info = team_info,
    wc_history = wc_features,
    recent_form = recent_form,
    seasonal = seasonal_features
  )
}

# ================================================================
# FIXED: PREDICT MATCH FUNCTION
# ================================================================

predict_match <- function(team1, team2, data, verbose = TRUE) {

  # Standardize team names with robust handling
  name_map <- create_team_name_map()
  team1_std <- standardize_team_name(team1, name_map)
  team2_std <- standardize_team_name(team2, name_map)

  if (is.na(team1_std) || is.na(team2_std)) {
    if (verbose) cat("Warning: Could not standardize team names\n")
    return(NULL)
  }

  # Extract features using standardized names
  if (verbose) cat("Extracting features for", team1_std, "...\n")
  t1_features <- extract_team_features(team1_std, data)

  if (is.null(t1_features)) {
    if (verbose) cat("Warning: Could not extract features for", team1_std, "\n")
    return(NULL)
  }

  if (verbose) cat("Extracting features for", team2_std, "...\n")
  t2_features <- extract_team_features(team2_std, data)

  if (is.null(t2_features)) {
    if (verbose) cat("Warning: Could not extract features for", team2_std, "\n")
    return(NULL)
  }

  # Get match info
  match_info <- data$team_fixtures %>%
    mutate(
      first_team = str_trim(first_team),
      second_team = str_trim(second_team)
    ) %>%
    filter(first_team == team1_std & second_team == team2_std) %>%
    mutate(stadium = str_trim(str_extract(Venue, "^[^,]+"))) %>%
    left_join(data$stadium, by = "stadium") %>%
    dplyr::select(Date, first_team, second_team, stadium, city, country,
                  elevation_m, avg_temp_c, avg_humidity_pct)

  # If no match found, try swapping teams
  if (nrow(match_info) == 0) {
    match_info <- data$team_fixtures %>%
      mutate(
        first_team = str_trim(first_team),
        second_team = str_trim(second_team)
      ) %>%
      filter(first_team == team2_std & second_team == team1_std) %>%
      mutate(stadium = str_trim(str_extract(Venue, "^[^,]+"))) %>%
      left_join(data$stadium, by = "stadium") %>%
      dplyr::select(Date, first_team, second_team, stadium, city, country,
                    elevation_m, avg_temp_c, avg_humidity_pct)
  }

  # Head to head
  h2h_data <- data$team_head_head %>%
    filter(league == team1_std & opponent == team2_std)

  # Compute signals (same as before)
  safe_extract <- function(obj, field, default = 0.5) {
    if (is.null(obj) || length(obj) == 0) return(default)
    val <- obj[[field]]
    if (is.null(val) || length(val) == 0 || !is.numeric(val)) return(default)
    if (is.na(val) || !is.finite(val)) return(default)
    return(val)
  }

  signals <- list(
    fifa_rank = compute_signal(
      safe_extract(t1_features$info, "FIFA.Rank", 50),
      safe_extract(t2_features$info, "FIFA.Rank", 50),
      higher_is_better = FALSE
    ),
    squad_quality = compute_signal(
      safe_extract(t1_features$info, "Avg.Overall", 50),
      safe_extract(t2_features$info, "Avg.Overall", 50)
    ),
    top3_quality = compute_signal(
      safe_extract(t1_features$info, "Top.3", 50),
      safe_extract(t2_features$info, "Top.3", 50)
    ),
    gk_quality = compute_signal(
      safe_extract(t1_features$info, "GK", 50),
      safe_extract(t2_features$info, "GK", 50)
    ),
    def_quality = compute_signal(
      safe_extract(t1_features$info, "DEF", 50),
      safe_extract(t2_features$info, "DEF", 50)
    ),
    mid_quality = compute_signal(
      safe_extract(t1_features$info, "MID", 50),
      safe_extract(t2_features$info, "MID", 50)
    ),
    fwd_quality = compute_signal(
      safe_extract(t1_features$info, "FWD", 50),
      safe_extract(t2_features$info, "FWD", 50)
    ),
    recent_3yr = compute_signal(
      safe_extract(t1_features$seasonal, "recent_3yr_win_rate", 0.5),
      safe_extract(t2_features$seasonal, "recent_3yr_win_rate", 0.5)
    ),
    recent_5yr = compute_signal(
      safe_extract(t1_features$seasonal, "recent_5yr_win_rate", 0.5),
      safe_extract(t2_features$seasonal, "recent_5yr_win_rate", 0.5)
    ),
    weighted_form = compute_signal(
      safe_extract(t1_features$seasonal, "weighted_win_rate", 0.5),
      safe_extract(t2_features$seasonal, "weighted_win_rate", 0.5)
    ),
    momentum = compute_signal(
      safe_extract(t1_features$seasonal, "form_momentum", 0),
      safe_extract(t2_features$seasonal, "form_momentum", 0)
    ),
    trend = compute_signal(
      safe_extract(t1_features$seasonal, "trend_win_rate", 0),
      safe_extract(t2_features$seasonal, "trend_win_rate", 0)
    ),
    stability = compute_signal(
      safe_extract(t1_features$seasonal, "stability_score", 0.5),
      safe_extract(t2_features$seasonal, "stability_score", 0.5)
    ),
    wc_experience = compute_signal(
      safe_extract(t1_features$seasonal, "wc_appearances", 0),
      safe_extract(t2_features$seasonal, "wc_appearances", 0)
    ),
    avg_wc_score = compute_signal(
      safe_extract(t1_features$seasonal, "avg_wc_score", 0.5),
      safe_extract(t2_features$seasonal, "avg_wc_score", 0.5)
    ),
    best_wc_score = compute_signal(
      safe_extract(t1_features$seasonal, "best_wc_score", 0.5),
      safe_extract(t2_features$seasonal, "best_wc_score", 0.5)
    ),
    knockout_rate = compute_signal(
      safe_extract(t1_features$seasonal, "knockout_rate", 0.5),
      safe_extract(t2_features$seasonal, "knockout_rate", 0.5)
    ),
    wc_win_rate = compute_signal(
      safe_extract(t1_features$wc_history, "win_rate", 0.5),
      safe_extract(t2_features$wc_history, "win_rate", 0.5)
    ),
    wc_net_strength = compute_signal(
      safe_extract(t1_features$wc_history, "net_strength", 0),
      safe_extract(t2_features$wc_history, "net_strength", 0)
    ),
    wc_attack = compute_signal(
      safe_extract(t1_features$wc_history, "attack_strength", 1),
      safe_extract(t2_features$wc_history, "attack_strength", 1)
    ),
    wc_defense = compute_signal(
      safe_extract(t1_features$wc_history, "defense_weakness", 1),
      safe_extract(t2_features$wc_history, "defense_weakness", 1),
      higher_is_better = FALSE
    ),
    recent_win_rate = compute_signal(
      safe_extract(t1_features$recent_form, "win_rate_recent", 0.5),
      safe_extract(t2_features$recent_form, "win_rate_recent", 0.5)
    ),
    recent_goals_for = compute_signal(
      safe_extract(t1_features$recent_form, "avg_goals_for", 1),
      safe_extract(t2_features$recent_form, "avg_goals_for", 1)
    ),
    recent_goals_against = compute_signal(
      safe_extract(t1_features$recent_form, "avg_goals_against", 1),
      safe_extract(t2_features$recent_form, "avg_goals_against", 1),
      higher_is_better = FALSE
    ),
    win_vs_qualified = compute_signal(
      safe_extract(t1_features$recent_form, "win_rate_vs_qualified", 0.5),
      safe_extract(t2_features$recent_form, "win_rate_vs_qualified", 0.5)
    ),
    last3_form = compute_signal(
      safe_extract(t1_features$recent_form, "last_3_win_rate", 0.5),
      safe_extract(t2_features$recent_form, "last_3_win_rate", 0.5)
    ),
    home_advantage = {
      if (nrow(match_info) > 0 && !is.na(match_info$country[1])) {
        if (match_info$country[1] == team1_std) {
          compute_signal(
            safe_extract(t1_features$recent_form, "home_win_rate", 0.5),
            safe_extract(t2_features$recent_form, "away_win_rate", 0.5)
          )
        } else {
          0.5
        }
      } else {
        0.5
      }
    },
    altitude_factor = {
      stadium_alt <- ifelse(nrow(match_info) > 0 && !is.na(match_info$elevation_m[1]),
                            match_info$elevation_m[1], 0)
      0.5 + 0.3 * (1 - exp(-stadium_alt / 2000))
    },
    head_to_head = {
      if (nrow(h2h_data) > 0) {
        h2h <- h2h_data[1, ]
        total <- h2h$MP
        if (is.numeric(total) && total > 0) {
          compute_signal(h2h$W / total, h2h$L / total)
        } else 0.5
      } else 0.5
    }
  )

  # Weights
  weights <- c(
    fifa_rank          = 3.0,
    squad_quality      = 2.5,
    top3_quality       = 1.5,
    gk_quality         = 0.8,
    def_quality        = 1.0,
    mid_quality        = 1.0,
    fwd_quality        = 1.0,
    recent_3yr         = 2.0,
    recent_5yr         = 1.5,
    weighted_form      = 2.0,
    momentum           = 1.0,
    trend              = 0.8,
    stability          = 0.5,
    wc_experience      = 2.0,
    avg_wc_score       = 1.5,
    best_wc_score      = 1.0,
    knockout_rate      = 1.5,
    wc_win_rate        = 1.5,
    wc_net_strength    = 1.2,
    wc_attack          = 1.0,
    wc_defense         = 1.0,
    recent_win_rate    = 2.0,
    recent_goals_for   = 1.0,
    recent_goals_against = 1.0,
    win_vs_qualified   = 1.5,
    last3_form         = 1.5,
    home_advantage     = 2.5,
    altitude_factor    = 2.0,
    head_to_head       = 1.0
  )

  # Bayesian aggregation
  signal_vec <- setNames(
    vapply(names(weights), function(nm) {
      val <- signals[[nm]]
      if (is.null(val) || length(val) == 0 || is.na(val)) 0.5 else as.numeric(val)[1]
    }, numeric(1)),
    names(weights)
  )

  log_odds_signals <- log(signal_vec / (1 - signal_vec + 1e-9) + 1e-9)
  total_log_odds <- sum(weights * log_odds_signals) / sum(weights)
  p_win_raw <- 1 / (1 + exp(-total_log_odds))
  probs <- calibrate_three_way(p_win_raw)

  return(list(
    team1 = team1_std,
    team2 = team2_std,
    probabilities = data.frame(
      Outcome = c(paste(team1_std, "Win"), "Draw", paste(team2_std, "Win")),
      Probability = c(probs["win"], probs["draw"], probs["loss"]) * 100
    ),
    raw_probability = p_win_raw,
    total_log_odds = total_log_odds,
    signals = data.frame(
      Signal = names(signal_vec),
      Score = round(signal_vec, 3),
      Weight = weights,
      LogOdds = round(log_odds_signals, 3),
      Favours = ifelse(signal_vec > 0.5, team1_std,
                       ifelse(signal_vec < 0.5, team2_std, "Neutral"))
    ),
    match_info = match_info
  ))
}

# ================================================================
# PREDICT ALL MATCHES
# ================================================================

predict_all_matches <- function(fixtures_data, data, verbose = TRUE) {

  # Initialize result columns
  fixtures_data$prob_team1_win <- NA_real_
  fixtures_data$prob_draw <- NA_real_
  fixtures_data$prob_team2_win <- NA_real_
  fixtures_data$most_likely <- NA_character_
  fixtures_data$confidence <- NA_real_

  # Get total number of valid matches
  valid_matches <- which(!is.na(fixtures_data$second_team) &
                           !grepl("Round", fixtures_data$first_team) &
                           !grepl("Quarterfinal", fixtures_data$first_team) &
                           !grepl("Semifinal", fixtures_data$first_team) &
                           !grepl("Final", fixtures_data$first_team) &
                           !grepl("play-off", fixtures_data$first_team))
  total <- length(valid_matches)

  cat("\n", rep("=", 60), "\n")
  cat("PREDICTING ALL GROUP STAGE MATCHES\n")
  cat("Total matches to predict:", total, "\n")
  cat(rep("=", 60), "\n\n")

  # Loop through each row
  for (i in 1:nrow(fixtures_data)) {

    # Skip invalid matches
    if (is.na(fixtures_data$second_team[i]) ||
        grepl("Round", fixtures_data$first_team[i]) ||
        grepl("Quarterfinal", fixtures_data$first_team[i]) ||
        grepl("Semifinal", fixtures_data$first_team[i]) ||
        grepl("Final", fixtures_data$first_team[i]) ||
        grepl("play-off", fixtures_data$first_team[i])) {
      next
    }

    team1 <- fixtures_data$first_team[i]
    team2 <- fixtures_data$second_team[i]

    if (verbose) {
      cat(sprintf("\n[%d/%d] Predicting: %s vs %s\n",
                  i, nrow(fixtures_data), team1, team2))
    }

    tryCatch({
      # Run prediction
      result <- predict_match(team1, team2, data, verbose = FALSE)

      if (is.null(result)) {
        if (verbose) cat("  SKIPPED: Could not generate prediction\n")
        next
      }

      # Extract probabilities
      prob_team1 <- result$probabilities$Probability[1]
      prob_draw <- result$probabilities$Probability[2]
      prob_team2 <- result$probabilities$Probability[3]

      # Store results
      fixtures_data$prob_team1_win[i] <- round(prob_team1, 1)
      fixtures_data$prob_draw[i] <- round(prob_draw, 1)
      fixtures_data$prob_team2_win[i] <- round(prob_team2, 1)

      # Determine most likely outcome
      probs <- c(prob_team1, prob_draw, prob_team2)
      max_prob <- max(probs)
      outcome <- c(paste(team1, "Win"), "Draw", paste(team2, "Win"))[which.max(probs)]

      fixtures_data$most_likely[i] <- outcome
      fixtures_data$confidence[i] <- round(max_prob, 1)

      if (verbose) {
        cat(sprintf("  %s: %.1f%% | Draw: %.1f%% | %s: %.1f%%\n",
                    team1, prob_team1, prob_draw, team2, prob_team2))
        cat(sprintf("  → Most likely: %s (%.1f%%)\n", outcome, max_prob))
        cat("  ──────────────────────────────────────────────\n")
      }

    }, error = function(e) {
      if (verbose) {
        cat(sprintf("  ERROR: %s\n", e$message))
        cat("  ──────────────────────────────────────────────\n")
      }
    })
  }

  cat("\n", rep("=", 60), "\n")
  cat("PREDICTION COMPLETE!\n")
  cat(rep("=", 60), "\n\n")

  return(fixtures_data)
}

# ================================================================
# MAIN EXECUTION
# ================================================================

# Load data with standardization
data <- load_wc_data_standardized()

# Get fixtures
fixtures <- data$team_fixtures

# Predict all group stage matches
predicted <- predict_all_matches(fixtures, data, verbose = TRUE)

# View results
head(predicted)

predicted %>%
  dplyr::select(Date, first_team, second_team, most_likely, confidence, prob_draw)
