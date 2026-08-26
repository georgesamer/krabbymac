library(ggplot2)

plot_burger_trends <- function(data) {
  if (!all(c("year", "big_mac_usd", "krabby_patty_usd") %in% colnames(data))) {
    stop("Dataset missing required columns for plotting.")
  }
  
  p <- ggplot(data, aes(x = year)) +
    geom_line(aes(y = big_mac_usd, color = "Big Mac"), linewidth = 1) +
    geom_line(aes(y = krabby_patty_usd, color = "Krabby Patty"), linewidth = 1, linetype = "dashed") +
    labs(
      title = "Burger Price Trends (2002 - 2018)",
      x = "Year",
      y = "Price in USD",
      color = "Burger Type"
    ) +
    theme_minimal()
  
  return(p)
}