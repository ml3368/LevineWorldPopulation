#' CountryPopulation will take a country name and return a graph of the
#' population over time.
#'
#' @param country is the name of the country as a character string to plot the population of over time.
#' @return A graph of the country's population over time from 1950 to 2020.
#' @export
CountryPopulation <- function(country){
  library(tidyverse)
  if(nrow(WorldPopulation %>%
          filter(Country == country)) == 0){
    stop("Must be a country name as a string")
  }else{
  graph <- WorldPopulation %>%
    filter(Country == country) %>%
    ggplot() +
    geom_line(aes(x = Year, y = Population)) +
    labs(title = paste("Population of",country,"over time"),
         x = "Year", y = "Population")
  return(graph)}
}
