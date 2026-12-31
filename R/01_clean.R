# 01_clean.R: read and tidy the NIJ Georgia recidivism data
# install.packages(c("tidyverse", "janitor"))
library(tidyverse)

raw <- read_csv("data/nij_georgia_recidivism_full.csv", show_col_types = FALSE)

# The CSV has four placeholder column names; restore them from the codebook (positions 18, 26-28)
raw <- raw |>
  rename(
    Prior_Arrest_Episodes_PPViolationCharges          = `_v1`,
    Prior_Conviction_Episodes_PPViolationCharges      = `_v2`,
    Prior_Conviction_Episodes_DomesticViolenceCharges = `_v3`,
    Prior_Conviction_Episodes_GunCharges              = `_v4`
  )

yes_no <- function(x) if_else(is.na(x), NA, x %in% c("Yes", "TRUE", "true", "1"))  # blanks stay NA

rec <- raw |>
  janitor::clean_names() |>
  mutate(
    across(c(gang_affiliated, starts_with("recidivism_"), starts_with("condition_"),
             starts_with("violations_"), employment_exempt), yes_no),
    age_at_release = factor(age_at_release, ordered = TRUE),
    supervision_level_first = factor(supervision_level_first, levels = c("Standard", "High", "Specialized")),
    # year of first rearrest (NA = none within 3 years)
    rearrest_year = case_when(
      recidivism_arrest_year1 ~ 1L,
      recidivism_arrest_year2 ~ 2L,
      recidivism_arrest_year3 ~ 3L,
      TRUE ~ NA_integer_
    )
  )

glimpse(rec)
write_rds(rec, "data/rec_clean.rds")
