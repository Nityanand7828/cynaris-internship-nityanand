# Data Cleaning Log: Week 2 Day 4

Date: 17 Dec 2026
Notebook: data_cleaning.ipynb
Output: cleaned_dataset.csv

## Important note on the data

The source is the public Superstore sample dataset, which has no missing values or duplicates. For practice I created a messy copy by deliberately adding: missing values (Profit, Discount, Segment), inconsistent Region text (capital letters and extra spaces) and 50 duplicate rows. These problems are simulated, not real, and the imputed values in cleaned_dataset.csv are not real values.

## Cleaning decisions

| #   | Problem                                         | Decision                                                 | Reason                                               |
| --- | ----------------------------------------------- | -------------------------------------------------------- | ---------------------------------------------------- |
| 1   | 50 duplicate rows                               | Removed with drop_duplicates()                           | Exact copies would double count sales                |
| 2   | Region had 12 spellings (WEST, " West " etc.)   | strip() and title()                                      | Same region was treated as different groups          |
| 3   | Missing Profit (300) and Discount (200)         | Filled with the column median                            | Numeric and skewed, median is not pulled by outliers |
| 4   | Missing Segment (150)                           | Filled with the mode                                     | Categorical column                                   |
| 5   | 1,167 Sales outliers (above 498.93 by IQR rule) | Capped in a new column Sales_capped, original Sales kept | Large orders are real, so I did not delete them      |

## Before / after

| Check                | Before | After               |
| -------------------- | ------ | ------------------- |
| Rows                 | 10044  | 9994                |
| Missing values       | 655    | 0                   |
| Duplicate rows       | 50     | 0                   |
| Region spellings     | 12     | 4                   |
| Sales outliers (IQR) | 1172   | 0 (in Sales_capped) |

## Effect of capping

Max Sales went from 22,638.48 to 498.93 and mean Sales from 229.86 to 140.28 in Sales_capped. Use Sales (original) when real revenue totals are needed.

## Limitations

- Median and mode imputation can hide real patterns. Profit especially depends on Sales and Discount.
- Forward-fill was not used because the missing values are random, not time-ordered.
