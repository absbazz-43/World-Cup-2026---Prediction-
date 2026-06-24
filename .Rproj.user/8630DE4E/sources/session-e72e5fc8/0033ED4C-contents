# FIFA World Cup 2026 Match Prediction Engine

## Overview

This project is a rule-based Bayesian football match prediction system developed for predicting FIFA World Cup 2026 matches.

The model combines:

* FIFA rankings
* Team squad strength
* Historical World Cup performance
* Recent form
* Seasonal trends
* Head-to-head history
* Environmental factors (stadium altitude, climate)
* Home advantage

into a unified Bayesian framework that produces:

* Team 1 win probability
* Draw probability
* Team 2 win probability

for every World Cup fixture.

---

# Project Structure

```
Processed_data/
│
├── team_processed.csv
├── team_wc_history.csv
├── team_recent_form.csv
├── team_head_head.csv
├── seasonal.csv
├── team_players.csv
├── fixtures.csv
├── stadium_info.csv
└── country_climate.csv
```

---

# Data Sources

## 1. Team Information

File:

```
team_processed.csv
```

Contains:

* FIFA ranking
* Overall squad rating
* Goalkeeper strength
* Defense rating
* Midfield rating
* Forward rating
* Top-3 player rating
* Historical win percentage

---

## 2. World Cup History

File:

```
team_wc_history.csv
```

Contains historical FIFA World Cup performance:

* Matches played
* Wins
* Draws
* Losses
* Goals scored
* Goals conceded
* Goal difference
* Tournament points
* Tournament stage

---

## 3. Recent Form

File:

```
team_recent_form.csv
```

Contains recent international matches:

* Opponent
* Goals For
* Goals Against
* Result
* Venue

Used to calculate:

* Recent win rate
* Recent goal scoring rate
* Recent defensive strength
* Performance against strong opponents

---

## 4. Head-to-Head History

File:

```
team_head_head.csv
```

Contains:

* Team
* Opponent
* Matches Played
* Wins
* Draws
* Losses

---

## 5. Seasonal Performance

File:

```
seasonal.csv
```

Contains long-term form statistics.

Used to calculate:

* Recent 3-year win rate
* Recent 5-year win rate
* Weighted win rate
* Momentum
* Stability
* Trend score
* World Cup appearance history

---

## 6. Stadium Information

File:

```
stadium_info.csv
```

Contains:

* Stadium
* City
* Country
* Elevation

Used for environmental adjustments.

---

## 7. Country Climate

File:

```
country_climate.csv
```

Contains:

* Average temperature
* Average humidity

Used to evaluate environmental adaptation.

---

# Team Name Standardization

One major challenge was inconsistent team naming across datasets.

Examples:

| Standard Name          | Variations     |
| ---------------------- | -------------- |
| South Korea            | Korea Republic |
| United States          | USA            |
| Côte d'Ivoire          | Ivory Coast    |
| Congo DR               | DR Congo       |
| Türkiye                | Turkey         |
| Curaçao                | Curacao        |
| Bosnia and Herzegovina | Bosnia         |
| Iran                   | IR Iran        |
| South Africa           | South Afrcia   |

A centralized mapping dictionary standardizes every team name before feature extraction.

This ensures all joins and lookups succeed regardless of source naming conventions.

---

# Feature Engineering

For every match:

```
Team A vs Team B
```

the system extracts four groups of features.

---

## A. Squad Quality Features

From FIFA and player ratings:

* FIFA Rank
* Avg Overall Rating
* Top-3 Player Rating
* Goalkeeper Rating
* Defense Rating
* Midfield Rating
* Forward Rating

---

## B. World Cup Features

Historical tournament performance:

* Total tournaments played
* World Cup win rate
* Goals per match
* Goals conceded per match
* Goal difference
* Knockout appearances
* Best tournament performance
* Average World Cup score

---

## C. Recent Form Features

Recent match performance:

* Recent win rate
* Last 3 match form
* Goal scoring rate
* Defensive record
* Win rate against qualified teams

---

## D. Seasonal Trend Features

Long-term performance:

* Recent 3-year win rate
* Recent 5-year win rate
* Weighted form
* Momentum
* Stability
* Trend

---

## E. Environmental Features

Match location adjustments:

### Home Advantage

If the match is hosted in the team's country.

### Altitude Adjustment

Based on stadium elevation.

Higher altitude venues slightly favor teams accustomed to such environments.

---

## F. Head-to-Head Features

Historical matchup results:

```
Team A vs Team B
```

Converted into a probability signal.

---

# Signal Transformation

Every feature is converted into a normalized signal:

```
0.0 → Strongly favors Team B
0.5 → Neutral
1.0 → Strongly favors Team A
```

Example:

```
FIFA Rank

Argentina = 2
Saudi Arabia = 58

Signal = 0.95
```

---

# Bayesian Aggregation

Each signal receives a weight.

Example:

```
FIFA Rank          = 3.0
Squad Quality      = 2.5
Recent Form        = 2.0
WC Experience      = 2.0
Head-to-Head       = 1.0
```

Signals are transformed into log-odds:

```
log(p/(1-p))
```

Weighted log-odds are aggregated:

```
Total Log Odds =
Σ(weight × signal_log_odds)
/ Σ(weight)
```

Converted back:

```
P(Team A Win)
=
1/(1+exp(-log_odds))
```

---

# Three-Way Calibration

Football has three outcomes:

* Win
* Draw
* Loss

The raw win probability is converted into:

```
P(Win)
P(Draw)
P(Loss)
```

using a calibration function.

Example:

| Outcome       | Probability |
| ------------- | ----------- |
| Argentina Win | 58%         |
| Draw          | 24%         |
| Algeria Win   | 18%         |

Total:

```
58 + 24 + 18 = 100%
```

---

# Prediction Workflow

For every fixture:

```
Mexico vs South Africa
```

the system:

1. Standardizes team names
2. Extracts team features
3. Extracts historical features
4. Extracts seasonal features
5. Extracts recent form
6. Extracts head-to-head information
7. Extracts environmental information
8. Creates normalized signals
9. Applies Bayesian aggregation
10. Produces three-way probabilities

---

# Output

Example:

| Match                  | Team1 Win | Draw  | Team2 Win |
| ---------------------- | --------- | ----- | --------- |
| Mexico vs South Africa | 54.2%     | 25.6% | 20.2%     |

Most likely outcome:

```
Mexico Win
```

Confidence:

```
54.2%
```

---

# Reproducing in Python

The logic is language-independent.

Equivalent Python implementation:

Libraries:

```python
pandas
numpy
scipy
statsmodels
```

Core steps:

```python
1. Load datasets
2. Standardize team names
3. Extract features
4. Convert features into signals
5. Apply weighted Bayesian aggregation
6. Calibrate win/draw/loss probabilities
```

# For reproduce the result 

```
1. Run the **Executor.R** in **R** Folder.

```
