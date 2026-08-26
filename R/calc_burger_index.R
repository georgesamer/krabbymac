library(dplyr)

calc_burger_index <- function(data) {
  if (!all(c("year", "country", "big_mac_usd", "krabby_patty_usd") %in% colnames(data))) {
    stop("Invalid columns in input dataset.")
  }
  
  result <- data |>
    mutate(
      price_ratio = big_mac_usd / krabby_patty_usd,
      patty_equivalence = round(big_mac_usd / krabby_patty_usd, 2)
    )
  
  return(result)
}