# Hotel Booking Data Analysis

A comprehensive R-based data analysis project examining hotel booking patterns, cancellation rates, and pricing trends across multiple cities in India.

## Project Overview

This project performs statistical analysis and visualization on hotel booking data, including:
- Summary statistics and exploratory data analysis
- Data visualizations (boxplots, bar charts, line charts, scatterplots)
- Statistical hypothesis testing
- Analysis of Average Daily Rate (ADR), cancellation patterns, and booking trends

## Files

- `group_assignment.R` - Main R script containing all analysis code
- `finalized dataset.csv` - Hotel booking dataset (119,392 records)

## Prerequisites

- R (version 3.6 or higher)
- RStudio (recommended) or any R IDE
- Required R packages:
  - `readxl` (for data import)
  - `ggplot2` (for visualizations)

## Installation

1. Install required R packages:
```r
install.packages("readxl")
install.packages("ggplot2")
```

2. Update the file path in `group_assignment.R` (line 4) to point to your dataset location:
```r
df <- read.csv("path/to/your/finalized dataset.csv")
```

## Usage

1. Open `group_assignment.R` in RStudio or your R IDE
2. Update the CSV file path on line 4 to match your system
3. Run the script either:
   - Line by line in the R console
   - Or execute the entire script using `source("group_assignment.R")`

## Dataset Description

The dataset contains hotel booking information with the following key variables:
- **hotel**: Hotel name and location (e.g., "Resort Hotel - Mumbai")
- **is_canceled**: Cancellation status (0 = Not Canceled, 1 = Canceled)
- **arrival_date_year/month/day**: Booking arrival dates
- **stays_in_weekend_nights/week_nights**: Length of stay
- **adults/children**: Number of guests
- **meal**: Meal type (BB, HB, FB, etc.)
- **country**: Guest country code
- **adr**: Average Daily Rate (pricing)
- **city**: Hotel city location
- **customer_type**: Type of customer (Transient, Contract, etc.)
- **reservation_status**: Current booking status

## Analysis Components

### 1. Summary Statistics
- Data structure and overview
- Maximum/minimum values for key variables
- Range calculations
- Frequency tables for categorical variables

### 2. Visualizations

#### Boxplot: ADR by Hotel Type
Compares Average Daily Rate distributions across different hotel types.

#### Stacked Bar Chart: Cancellation by Meal Type
Shows cancellation patterns broken down by meal type.

#### Line Chart: ADR by Arrival Month
Displays seasonal pricing trends throughout the year.

#### Bar Chart: Number of Bookings by City
Visualizes booking volume across different cities.

#### Scatterplot: ADR vs Total Nights
Explores the relationship between pricing and length of stay.

#### Grouped Bar Chart: Cancellation Status by Hotel
Compares cancellation rates between different hotel types.

### 3. Statistical Analysis

#### Normal Distribution Functions
- **rnorm**: Simulates ADR values based on observed mean and standard deviation
- **pnorm**: Calculates probability that ADR is less than a specified value (e.g., 150)
- **qnorm**: Determines ADR at specific percentiles (e.g., 95th percentile)

#### Binomial Test
Tests whether the cancellation rate is significantly different from 30% using a two-sided binomial test.

## Output

The script generates:
- Console output with summary statistics and test results
- Multiple ggplot2 visualizations displayed in the R graphics device
- Statistical test results including p-values and confidence intervals

## Notes

- Ensure the CSV file path is correctly specified for your system
- All visualizations use `theme_minimal()` for clean, professional appearance
- The script handles factor conversions for proper categorical analysis
- Some visualizations include rotated x-axis labels for better readability

## Author

ASC Group Assignment Project

## License

This project is for educational/academic purposes.

