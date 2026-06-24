library(readxl)
library(googlesheets4)
library(dplyr)
library(purrr)
library(readr)

# IMPORTANT: Authenticate first


# Create directory for football data
dir.create("football_data", showWarnings = FALSE)

# Read the master sheet
master <- read_excel("~/Downloads/Owned.xlsx")

## Helper: flatten any list-columns into plain character columns
fix_list_cols <- function(df){
  df %>%
    mutate(across(
      where(is.list),
      ~ map_chr(.x, function(cell){
        if (is.null(cell) || length(cell) == 0) return(NA_character_)
        paste(unlist(cell), collapse = "; ")
      })
    ))
}

## Function to download a single sheet
download_sheet_data <- function(sheet_name, sheet_url) {
  tryCatch({
    cat("\nProcessing:", sheet_name, "\n")

    tabs <- sheet_names(sheet_url)

    for(tab in tabs){
      tryCatch({
        cat("  - Downloading tab:", tab, "\n")

        df <- read_sheet(sheet_url, sheet = tab)
        df <- fix_list_cols(df)

        # Create safe filenames
        safe_sheet <- gsub("[^A-Za-z0-9_-]", "_", sheet_name)
        safe_tab   <- gsub("[^A-Za-z0-9_-]", "_", tab)

        file_name <- file.path(
          "football_data",
          paste0(safe_sheet, "_", safe_tab, ".csv")
        )

        # Save the data
        write.csv(df, file_name, row.names = FALSE)
        cat("    ✓ Saved:", basename(file_name), "\n")

      }, error = function(e) {
        cat("    ✗ Error in tab:", tab, "-", e$message, "\n")
      })
    }

  }, error = function(e) {
    cat("✗ Error processing sheet:", sheet_name, "-", e$message, "\n")
  })
}

# Use walk to iterate and save files (no data stored in memory)
cat("Starting download...\n")
walk(
  seq_len(nrow(master)),
  function(i) {
    download_sheet_data(
      master$`Sheet Name`[i],
      master$URL[i]
    )
  }
)

# Summary
cat("\n========================================\n")
saved_files <- list.files("football_data", pattern = "\\.csv$")
cat("Successfully saved", length(saved_files), "CSV files to football_data/\n")
cat("========================================\n")

# Optional: Show first few saved files
if (length(saved_files) > 0) {
  cat("\nFirst 10 saved files:\n")
  print(head(saved_files, 10))
}


# Read all CSV files and categorize them

all_files <- list.files(
  path = "football_data",
  pattern = "\\.csv$",
  full.names = TRUE
)


#### Need to read all seasonal data ###########################


seasonal_files <- grep("_seas\\.csv$", all_files, value = TRUE)


seasonal_data <- map_df(
  seasonal_files,
  ~ {
    league_name <- gsub("_seas\\.csv$", "", basename(.x))
    df <- read_csv(.x, show_col_types = FALSE,
                   col_types = cols(.default = col_character()))  # Read all as character
    df <- df %>% mutate(league = league_name, .before = 1)
    df
  }
)


###### Seasonal data manipulation

seasonal_information <- seasonal_data %>%
  filter(!is.na(Squad)) %>%
  select(league, Season, Squad, W, D, L) %>%
  mutate(
    W = as.numeric(W),
    D = as.numeric(D),
    L = as.numeric(L),
    total_matches = W + D + L
  ) %>%
  filter(!is.na(total_matches))


##### Recent performance in wc

recent_files <- grep("_rf\\.csv$", all_files, value = TRUE)


# First, identify the files correctly
recent_files <- list.files(
  path = "football_data",
  pattern = "_rf\\.csv$",  # Files ending with _rf.csv
  full.names = TRUE
)

cat("Found", length(recent_files), "recent files:\n")
print(basename(recent_files))

# Read only recent files
recent_data <- map_df(
  recent_files,  # Use the filtered list, not seasonal_files
  ~ {
    league_name <- gsub("_rf\\.csv$", "", basename(.x))  # Extract league name from filename
    df <- read_csv(.x, show_col_types = FALSE,
                   col_types = cols(.default = col_character()))
    df <- df %>% mutate(league = league_name, .before = 1)
    df
  }
) %>%
  filter(!is.na(Result))

recent_data



###### Head to Head comparison

h2h_files <- grep("_h2h\\.csv$", all_files, value = TRUE)

h2h_data <- map_df(
  h2h_files,  # Use the filtered list, not seasonal_files
  ~ {
    league_name <- gsub("_h2h\\.csv$", "", basename(.x))  # Extract league name from filename
    df <- read_csv(.x, show_col_types = FALSE,
                   col_types = cols(.default = col_character()))
    df <- df %>% mutate(league = league_name, .before = 1)
    df
  }
)


#### History dataset ###########

history_files <- grep("_history\\.csv$", all_files, value = TRUE)

history_data <- map_df(
  history_files,  # Use the filtered list, not seasonal_files
  ~ {
    league_name <- gsub("_history\\.csv$", "", basename(.x))  # Extract league name from filename
    df <- read_csv(.x, show_col_types = FALSE,
                   col_types = cols(.default = col_character()))
    df <- df %>% mutate(league = league_name, .before = 1)
    df
  }
) %>%
  filter(!is.na(Squad) )

history_data %>%
  View()



##### datasets

write.csv(history_data, file = "team_history_data.csv", row.names =F )

write.csv(h2h_data, file = "team_head_2_head.csv",row.names = F)

write.csv(recent_data, file = "team_recent_data.csv",row.names = F)

write.csv(h2h_data, file = "team_seasonal.csv",row.names = F)

#################### Datasets ##################

team_information <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_country_.csv")
team_information

team_players <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_players.csv")
team_players

team_ranks <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_ranks.csv")
team_ranks

team_country <- read.csv("~/Documents/wc_predictpr/football_data/Football_Data_Team_Name_.csv")
team_country
