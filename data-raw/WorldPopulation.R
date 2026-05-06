library(tidyverse)

#Read in the data with some cleaning
WorldPop <- readxl::read_excel("data-raw/World_Population.xlsx",
                               sheet = 1, range = "A17:BZ306")

WorldPopulation <- WorldPop %>%
  filter(Type == "Country/Area") %>%
  rename("Country" = "Region, subregion, country or area *") %>%
  select(Country, as.character(c(1950:2020)))
WorldPopulation <- WorldPopulation %>%
  pivot_longer(
    as.character(1950:2020),
    names_to = "Year",
    values_to = "Population"
  )
WorldPopulation$Population <- as.numeric(WorldPopulation$Population)
WorldPopulation$Year <- as.numeric(WorldPopulation$Year)

#Save the data frame to the data directory as WorldPopulation.rda
usethis::use_data(WorldPopulation, overwrite = TRUE)
