library(testthat)

test_that("calc_burger_index calculates ratios correctly", {
  df <- get_burger_data()
  res <- calc_burger_index(df)
  expect_true("price_ratio" %in% colnames(res))
  expect_equal(res$patty_equivalence[1], round(df$big_mac_usd[1] / df$krabby_patty_usd[1], 2))
})