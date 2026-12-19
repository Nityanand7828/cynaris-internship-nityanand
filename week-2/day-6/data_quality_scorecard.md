# Data Quality Scorecard: Superstore Orders

**Dataset:** Superstore sample (public), 9,994 rows x 21 columns
**Checked on:** 19 Dec 2026 | **Tool:** pandas checks + Great Expectations 1.25.0

## 1. DAMA dimension scores

| Dimension        | Check                                 | Result                                                         |
| ---------------- | ------------------------------------- | -------------------------------------------------------------- |
| Completeness     | Non-null cells                        | 100%                                                           |
| Uniqueness       | Row ID unique                         | 100%                                                           |
| Validity         | Sales > 0, Quantity > 0, Discount 0-1 | 100%                                                           |
| Consistency      | Ship Date >= Order Date               | 100%                                                           |
| Accuracy (proxy) | Profit <= Sales                       | 100% (proxy only; no reference source to verify real accuracy) |
| Timeliness       | Age of latest order                   | Latest order is about 3,276 days (9 years) old: **stale**      |

## 2. Great Expectations results

- Suite of 8 expectations (not null, unique, ranges, allowed values, date order).
- Clean data: 8/8 passed.
- Test run with 3 **intentionally injected** errors (Order ID null, Discount 1.8, Region "Nrth"): GX caught all 3 (5/8 passed, 62.5%).
- Note: the 3 errors were simulated by us on a copy; the real dataset had none.

## 3. PII classification

| Column        | Class        | Strategy                              |
| ------------- | ------------ | ------------------------------------- |
| Customer ID   | Confidential | Tokenise (salted SHA-256)             |
| Customer Name | Confidential | Mask (or drop from BI)                |
| Postal Code   | Internal     | Generalise to first 3 digits          |
| City          | Internal     | Keep; do not combine with name/postal |

Unique customers before and after tokenising: 793 / 793, so analysis still works.

## 4. Recommendations

1. **Timeliness:** do not use this data for current decisions; get a fresher feed and define a refresh schedule.
2. **Automate:** run the GX checkpoint on every data refresh and block the dashboard load if it fails.
3. **More rules:** add checks for postal code format, Profit vs Discount plausibility, Category/Sub-Category mapping.
4. **PII:** tokenise/mask before data reaches the BI dashboard; keep raw data restricted; store the salt in a secret manager, not in code.
5. **Contract:** SLA values in data_contract.yaml are a draft; the consumer must approve them.
6. **Accuracy:** needs a trusted reference source (e.g. finance totals) to verify beyond the proxy check.
