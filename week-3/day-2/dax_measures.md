\# Week 3 Day 2 - DAX Basics



Built in Power BI on the Superstore dataset (file: superstore\_dax.pbix, kept locally).



\## 1. CALCULATE - West Sales (measure)

```

West Sales = CALCULATE(\[Total Sales], Superstore\[Region] = "West")

```

CALCULATE evaluates a measure under a changed filter context. Here Total Sales is calculated only for the West region. Result: 725.46K.



\## 2. DATESYTD - Sales YTD (measure)

```

Sales YTD = CALCULATE(\[Total Sales], DATESYTD(Superstore\[Order Date]))

```

Year-to-date sales: adds sales from 1 January up to the current date in context and resets every new year. In a card with no date filter it shows the latest year (2017): 733.22K.



\## 3. EARLIER - Running Total Sales (calculated column)

```

Running Total Sales = SUMX(FILTER(Superstore, Superstore\[Order Date] <= EARLIER(Superstore\[Order Date])), Superstore\[Sales])

```

For each row, EARLIER returns that row's Order Date; FILTER keeps all orders on or before it and SUMX adds their sales. It must be a calculated column: as a measure it fails because there is no row context.



\## 4. Calculated column - Row Profit Margin

```

Row Profit Margin = DIVIDE(Superstore\[Profit], Superstore\[Sales])

```

Profit margin for every order row, stored in the table. Different from the Profit Margin % measure, which gives one overall value (12.47%) for whatever is filtered.



\## 5. Context transition - Avg Sales per Customer (measure)

```

Avg Sales per Customer = AVERAGEX(VALUES(Superstore\[Customer ID]), \[Total Sales])

```

AVERAGEX iterates over each customer (row context). Calling the measure \[Total Sales] inside it turns that row into a filter (context transition), so each customer gets only their own sales; then the average is taken.



\## Measure vs calculated column

\- Measure: calculated at query time for the current filter context, returns one value, not stored

\- Calculated column: calculated row by row at refresh time, stored in the table, uses row context



\## Row context vs filter context

\- Row context: "the current row" (calculated columns, iterators like SUMX/AVERAGEX)

\- Filter context: the filters coming from slicers, visuals and CALCULATE

