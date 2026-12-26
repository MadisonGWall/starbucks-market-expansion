library(tidyverse)
library(readxl)
library(janitor)

# Data from Census in 2023
census_leave_work <- read_xlsx(here::here("data", "raw", "leave_for_work.xlsx"))

census_leave_work <- census_leave_work |>
  mutate(
    across(everything(), ~ str_replace(.x, "%±.*", "")),
    across(-`Time`, ~ as.numeric(.x))
  ) |>
  select(-`...2`)

census_long <- pivot_longer(
  census_leave_work,
  cols = -`Time`,
  names_to = "State",
  values_to = "Percent"
)

census_wide <- pivot_wider(
  census_long,
  names_from = `Time`,
  values_from = `Percent`) |>
  filter(`State` != "District of Columbia")

leave_work_clean <- census_wide |>
  mutate(
    `6:00 AM - 9:59 AM` = `6:00 a.m. to 6:29 a.m.` + `6:30 a.m. to 6:59 a.m.` + `7:00 a.m. to 7:29 a.m.` + `7:30 a.m. to 7:59 a.m.` + `8:00 a.m. to 8:29 a.m.` + `8:30 a.m. to 8:59 a.m.` + `9:00 a.m. to 9:59 a.m.`,
    `10:00 AM - 3:59 PM` = `10:00 a.m. to 10:59 a.m.` + `11:00 a.m. to 11:59 a.m.` + `12:00 p.m. to 3:59 p.m.`,
    `4:00 PM - 11:59 PM` = `4:00 p.m. to 11:59 p.m.`
  ) |>
  select(`State`, `6:00 AM - 9:59 AM`, `10:00 AM - 3:59 PM`, `4:00 PM - 11:59 PM`)

saveRDS(leave_work_clean, here::here("data", "processed", "leave_work_2023.rds"))

rural_urban <- read_csv(here::here("data", "raw", "Ruralurbancontinuumcodes2023.csv"))

rural_urban_clean <- rural_urban |>
  clean_names() |>
  filter(attribute == "Description") |>
  mutate(
    metro = case_when(
      value == "Metro - Counties in metro areas of 1 million population or more" ~ "Urban",
      value == "Metro - Counties in metro areas of 250,000 to 1 million population" ~ "Urban",
      value == "Metro - Counties in metro areas of fewer than 250,000 population" ~ "Urban",
      value == "Nonmetro - Urban population of 20,000 or more, adjacent to a metro area" ~ "Suburban",
      value == "Nonmetro - Urban population of 5,000 to 20,000, adjacent to a metro area" ~ "Suburban",
      value == "Nonmetro - Urban population of 20,000 or more, not adjacent to a metro area" ~ "Rural",
      value == "Nonmetro - Urban population of 5,000 to 20,000, not adjacent to a metro area" ~ "Rural",
      value == "Nonmetro - Urban population of fewer than 5,000, adjacent to a metro area" ~ "Rural",
      value == "Nonmetro - Urban population of fewer than 5,000, not adjacent to a metro area" ~ "Rural"
    )
  ) |>
  select(fips, metro) |>
  rename(
    geoid = fips
  ) 

saveRDS(rural_urban_clean, here::here("data", "processed", "rural_urban_2023.rds"))
