# Walmart Sales Analysis

A SQL analysis of Walmart weekly sales. The first question I asked: **does the fuel price change how much a store sells?**

## The data

Public Walmart sales data from Kaggle: weekly sales for 45 stores, 6,435 rows. Each row has the store, the weekly sales amount, and a holiday flag. The full dataset also has economic factors for each week, such as fuel price, temperature, CPI, and unemployment rate.

I split the data into two SQL tables:

- `sales`: sales_id, store_id, weekly_sales, holiday_flag
- `economy`: sales_id, store_id, fuel (and the other economic factors)

## Analysis 1: Store-level price sensitivity

The query joins the two tables and pulls Store 1's sales for weeks when fuel cost $3.00 or less, from highest to lowest fuel price (15 weeks).

```sql
SELECT e.store_id, e.fuel, s.weekly_sales
FROM economy e
LEFT JOIN sales s ON e.sales_id = s.sales_id
WHERE e.fuel <= 3 AND e.store_id = 1
ORDER BY e.fuel DESC
LIMIT 15;
```

![Store 1 weekly sales by fuel price](Store-Level%20Price%20Sensitivity%20Analysis.png)

**What I found**

- Fuel ranged from $2.77 to $2.99 in these 15 weeks.
- Weekly sales stayed between $1.37M and $1.89M in 14 of the 15 weeks. The average was $1.57M.
- One week ($2.89 fuel) jumped to $2.39M. That week is not flagged as a holiday, so something other than fuel drove it.
- In this sample, small changes in fuel price did not clearly move Store 1's sales.

## Files

| File | What it is |
|---|---|
| `Walmart_sales_data_ Main_ dta_file.csv` | Sales table: 6,435 weekly records for 45 stores |
| `Store-Level Price Sensitivity Analysis.sql` | The SQL query above |
| `Store-Level Price Sensitivity Analysis.csv` | The query result (15 rows) |
| `Store-Level Price Sensitivity Analysis.png` | Chart of the result |

## Next steps

- Upload the `economy` table, so anyone can run the query from this repo
- Run the same check across all 45 stores, not only Store 1
- Add dates, to see which week caused the $2.39M spike
- Test the other economic factors: CPI, unemployment, and temperature

## Tools

SQL, CSV
