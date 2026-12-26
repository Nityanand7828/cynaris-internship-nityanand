\# Week 3 Day 5 - KPI Framework (Retail: Superstore)



Dashboard: KPI Summary page of the Looker Studio (Data Studio) report

https://datastudio.google.com/reporting/75a67b69-07bc-4e73-8281-10f99d9db3e6

Screenshot: kpi\_dashboard.png



\## 1. KPI definitions



| # | KPI | Formula | Owner | Frequency | Target | Type | Current (2014-2017) |

|---|---|---|---|---|---|---|---|

| 1 | Total Revenue | SUM(Sales) | Head of Sales | Monthly | +15% YoY | Lagging | 2,297,200.86 |

| 2 | Revenue Growth % | (This year Sales - Last year Sales) / Last year Sales | Head of Sales / Finance | Monthly, Yearly | >= 15% YoY | Lagging | 2016: +29.5%, 2017: +20.4% |

| 3 | Total Profit | SUM(Profit) | Finance Manager | Monthly | +15% YoY | Lagging | 286,397.02 |

| 4 | Profit Margin % | SUM(Profit) / SUM(Sales) | Finance Manager | Monthly | >= 13% | Lagging | 12.47% |

| 5 | Number of Orders | COUNT\_DISTINCT(Order ID) | Sales Operations | Weekly | +10% YoY | Lagging | 5,009 |

| 6 | Active Customers | COUNT\_DISTINCT(Customer ID) | Marketing / CRM | Monthly | +10% YoY | Lagging | 793 |

| 7 | Average Order Value (AOV) | SUM(Sales) / COUNT\_DISTINCT(Order ID) | Sales / Marketing | Monthly | >= 480 | Leading | 458.61 |

| 8 | Average Discount % | AVG(Discount) | Pricing / Category Manager |

