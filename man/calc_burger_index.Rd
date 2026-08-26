\name{calc_burger_index}
\alias{calc_burger_index}
\title{Calculate Burger Price Index}
\description{Calculates ratio and equivalence between Big Mac and Krabby Patty prices.}
\usage{
calc_burger_index(data)
}
\arguments{
  \item{data}{A data frame containing burger price data.}
}
\value{A data frame with added price_ratio and patty_equivalence columns.}
\examples{
data <- get_burger_data()
index_df <- calc_burger_index(data)
}