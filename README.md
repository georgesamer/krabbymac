# krabbymac 🍔📊

![R](https://img.shields.io/badge/R-%3E%3D4.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Build](https://img.shields.io/badge/build-passing-brightgreen)

`krabbymac` is an R package created as the final project for Harvard's **CS50's Introduction to Programming with R (CS50R)**.

The package loads, cleans, processes, and visualizes comparative pricing data between the **Big Mac** and the **Krabby Patty** across the years 2002 to 2018, blending real-world economic indexing concepts (inspired by *The Economist*'s Big Mac Index) with pop culture lore from SpongeBob SquarePants.

> **Note:** Krabby Patty pricing is fictional and sourced from references made throughout the show, for fun and for demonstrating data-analysis techniques. This is not a real economic dataset.

---

## 📑 Table of Contents

- [Project Video & Metadata](#-project-video--metadata)
- [Data Sources & Inspiration](#-data-sources--inspiration)
- [Package Architecture](#-package-architecture)
- [Installation](#-installation)
- [Usage Guide](#-usage-guide)
- [Unit Testing Coverage](#-unit-testing-coverage)
- [Contributing & Feedback](#-contributing--feedback)
- [License](#-license)

---

## 📽️ Project Video & Metadata

- **YouTube Project Overview**: [Watch the Video Demonstration](https://youtu.be/WvHbJ2k28C4)
- **Package Metadata**: See the [`DESCRIPTION`](DESCRIPTION) file for full author details and dependencies (`tidyverse`, `readr`, `dplyr`, `ggplot2`).

---

## 📌 Data Sources & Inspiration

The Krabby Patty pricing data was compiled from historical references mentioned throughout the SpongeBob SquarePants series, inspired by a thread from the r/dataisbeautiful community:

- **Reddit Data Source**: [Mentioned price of Krabby Patty in Bikini Bottom over time](https://www.reddit.com/r/dataisbeautiful/comments/qqbw5u/mentioned_price_of_krabby_patty_in_bikini_bottom/)

---

## 🛠️ Package Architecture

```text
krabbymac/
├── DESCRIPTION
├── LICENSE
├── NAMESPACE
├── R/
│   ├── calc_burger_index.R
│   ├── get_burger_data.R
│   └── plot_burger_trends.R
├── inst/
│   └── extdata/
│       └── burger_prices.csv
├── man/
│   ├── calc_burger_index.Rd
│   ├── get_burger_data.Rd
│   └── plot_burger_trends.Rd
└── tests/
    ├── testthat.R
    └── testthat/
        ├── test-calc_burger_index.R
        ├── test-get_burger_data.R
        └── test-plot_burger_trends.R
```

---

## 🚀 Installation

Install the development version directly from GitHub using `devtools`:

```r
# install.packages("devtools")
devtools::install_github("your-github-username/krabbymac")
```

---

## 📖 Usage Guide

### 1. Ingest & Clean Data — `get_burger_data()`

Loads the internal CSV (`inst/extdata/burger_prices.csv`), standardizes column names, handles missing metadata, and filters rows for 2002–2018.

```r
library(krabbymac)

df <- get_burger_data()
head(df)
```

```text
# A tibble: 6 × 5
   year krabby_patty_usd big_mac_usd price_ratio country
  <dbl>            <dbl>       <dbl>       <dbl> <chr>
1  2002             2.99        2.49        1.20 USA
2  2003             2.99        2.71        1.10 USA
3  2004             2.99        2.90        1.03 USA
4  2005           101.          3.06       33.0  USA
5  2006             2.99        3.15        0.95 USA
6  2007            25.          3.10        8.06 USA
```

`price_ratio` is defined as `krabby_patty_usd / big_mac_usd` — a value above 1 means the Krabby Patty was pricier that year.

### 2. Compute the Purchasing-Power Index — `calc_burger_index()`

Adds a `patty_equivalence` column: the inverse of `price_ratio`, representing how many Big Macs one Krabby Patty could "buy" in relative value.

```r
index_df <- calc_burger_index(df)
head(index_df)
```

```text
# A tibble: 6 × 6
   year krabby_patty_usd big_mac_usd price_ratio country patty_equivalence
  <dbl>            <dbl>       <dbl>       <dbl> <chr>               <dbl>
1  2002             2.99        2.49        1.20 USA                  0.83
2  2003             2.99        2.71        1.10 USA                  0.91
3  2004             2.99        2.90        1.03 USA                  0.97
4  2005           101.          3.06       33.0  USA                  0.03
5  2006             2.99        3.15        0.95 USA                  1.05
6  2007            25.          3.10        8.06 USA                  0.12
```

Note that `price_ratio` stays the same as Step 1 — only `patty_equivalence` (`1 / price_ratio`) is new.

### 3. Visualize Pricing Trends — `plot_burger_trends()`

Builds a static `ggplot2` line chart comparing both prices over time.

```r
p <- plot_burger_trends(df)
print(p)
```

Produces a trend chart from 2002–2018 highlighting the price spikes tied to specific episodes (e.g., 2005 and 2007). To make it interactive, wrap the result with `plotly::ggplotly(p)`.

### 4. Run the Test Suite

```r
library(testthat)

test_file("tests/testthat/test-get_burger_data.R")
test_file("tests/testthat/test-calc_burger_index.R")
test_file("tests/testthat/test-plot_burger_trends.R")
```

```text
[ FAIL 0 | WARN 0 | SKIP 0 | PASS 2 ]
[ FAIL 0 | WARN 0 | SKIP 0 | PASS 2 ]
[ FAIL 0 | WARN 0 | SKIP 0 | PASS 1 ]
```

---

## 🧪 Unit Testing Coverage

- File existence and non-empty data frame validation.
- Calculation accuracy for price ratios and equivalence values.
- `ggplot` object initialization and required layer checks.

---

## 🤝 Contributing & Feedback

Contributions, issues, and feature requests are welcome! Check the [issues page](https://github.com/your-github-username/krabbymac/issues) to report a bug or suggest a new economic-index visualization.

If you find this project interesting, please give it a **⭐ Star** on GitHub!

---

## 📄 License

Distributed under the terms in [`LICENSE`](LICENSE).