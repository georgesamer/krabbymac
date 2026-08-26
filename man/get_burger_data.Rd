\name{get_burger_data}
\alias{get_burger_data}
\title{Load Burger Price Dataset}
\description{Reads and cleans burger price comparison dataset from 2002 to 2018.}
\usage{
get_burger_data(file_path = NULL)
}
\arguments{
  \item{file_path}{Optional path to custom CSV file.}
}
\value{A tibble containing burger prices from 2002 to 2018.}
\examples{
data <- get_burger_data()
}