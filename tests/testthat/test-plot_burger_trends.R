library(testthat)
library(ggplot2)

test_that("plot_burger_trends generates ggplot object", {
  df <- get_burger_data()
  p <- plot_burger_trends(df)
  expect_s3_class(p, "ggplot")
})