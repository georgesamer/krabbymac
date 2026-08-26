library(readr)
library(dplyr)

get_burger_data <- function(file_path = NULL) {
  if (is.null(file_path)) {
    # List all possible paths to locate the data file
    paths_to_check <- c(
      system.file("extdata", "burger_prices.csv", package = "krabbymac"),
      "inst/extdata/burger_prices.csv",
      "../../inst/extdata/burger_prices.csv",
      "../inst/extdata/burger_prices.csv"
    )
    
    for (p in paths_to_check) {
      if (p != "" && file.exists(p)) {
        file_path <- p
        break
      }
    }
  }
  
  if (is.null(file_path) || !file.exists(file_path)) {
    stop("Data file not found.")
  }
  
  data <- read_csv(file_path, show_col_types = FALSE)
  
  # Convert column names to lowercase
  colnames(data) <- tolower(colnames(data))
  
  # Add a country column if it is missing
  if (!"country" %in% colnames(data)) {
    data <- data |> mutate(country = "USA")
  }
  
  data <- data |>
    filter(year >= 2002 & year <= 2018) |>
    arrange(year)
  
  return(data)
}