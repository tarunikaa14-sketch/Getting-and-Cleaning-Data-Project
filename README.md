# Getting and Cleaning Data Course Project

This repository contains the R script and documentation for the Coursera *Getting and Cleaning Data* course project using the Human Activity Recognition Using Smartphones dataset (`UCI HAR Dataset`).

## Repository Files
* **`run_analysis.R`**: Merges the training and test sets, extracts mean and standard deviation measurements, applies descriptive activity names and variable labels, and exports `tidy_data.txt`.
* **`CodeBook.md`**: Describes the dataset variables, identifiers (`subject` and `activity`), and data-cleaning transformations.
* **`README.md`**: Explains the repository structure and how to run `run_analysis.R`.

## How to Run the Script
1. Download and unzip the `UCI HAR Dataset` into your R working directory.
2. Ensure the `dplyr` package is installed (`install.packages("dplyr")`).
3. Run `source("run_analysis.R")` in R or RStudio to generate `tidy_data.txt`.
  
