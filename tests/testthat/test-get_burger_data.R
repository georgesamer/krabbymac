library(testthat)

test_that("get_burger_data loads valid data", {
  df <- get_burger_data()
  expect_true("year" %in% colnames(df))
  expect_true(all(df$year >= 2002 & df$year <= 2018))
})