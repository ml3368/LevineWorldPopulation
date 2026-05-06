#Checks to see if we get the error message when a country not in the data set
#is entered as the input.

test_that("Checking to see if we get an error message",{
  expect_error(CountryPopulation("test"))
  expect_error(CountryPopulation(52))
  expect_error(CountryPopulation("the moon"))
})
