\name{plot_burger_trends}
\alias{plot_burger_trends}
\title{Plot Burger Price Trends}
\description{Generates ggplot visualization comparing burger prices over time.}
\usage{
plot_burger_trends(data)
}
\arguments{
  \item{data}{A data frame containing year, big_mac_usd, and krabby_patty_usd.}
}
\value{A ggplot object.}
\examples{
data <- get_burger_data()
plot_burger_trends(data)
}