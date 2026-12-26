library(tidyverse)
library(janitor)

# Dunkin data processing-------------------------------------------------------
dunkin <- read_csv(here::here("data", "raw", "dunkin_stores.csv"))

dunkin <- dunkin |>
  clean_names() |>
  select(row_id, address_line_1, city, state, zip,
         loc_lat, loc_long) |>
  rename(
    lat = loc_lat,
    long = loc_long
  ) |>
  mutate(
    lat = if_else(lat == "N/A", NA, lat),
    lat = as.numeric(lat),
    long = if_else(long == "N/A", NA, long),
    long = as.numeric(long),
    type = "Dunkin"
  ) |>
  filter(state != "HI" & state != "AK")

write_csv(dunkin, file = here::here("data", "processed", "dunkin_clean.csv"))

# Starbucks data processing-----------------------------------------------------
starbucks <- read_csv(here::here("data", "raw", "starbucks.csv"))

starbucks <- starbucks |>
  clean_names() |>
  filter(country_code == "US") |>
  select(x1, city, postal_code, country_subdivision_code,
         latitude, longitude, country_code) |>
  rename(id = x1,
         state = country_subdivision_code,
         lat = latitude,
         long = longitude) |>
  mutate(
    type = "Starbucks"
  ) |>
  filter(state != "HI" & state != "AK")

write_csv(starbucks, file = here::here("data", "processed", "starbucks_clean.csv"))
