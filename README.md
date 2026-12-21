# Superstore Sales and Profit Analysis

## Question
Which products, regions and customers make an office-supplies retailer money, and where is it losing money?

## Dataset
Superstore Sales – a sample retail dataset from Tableau with 8,399 order lines (5,496 orders) from a Canadian office-supplies store, January 2009 to December 2012. Each line has the order date, region, customer segment, product category and sub-category, sales, discount and profit.

## Tools
PostgreSQL (data loading, grouping, CASE), Power BI (interactive dashboard, DAX measures, what-if parameter), Python (Pandas, Matplotlib, statsmodels) for the sales forecast and README charts

## Project Files
| File | What it contains |
|---|---|
| `sql/01_create_and_load.sql` | Creates the table, loads the CSV, fixes a spelling error and checks the data |
| `sql/02_analysis.sql` | 9 business questions answered with SQL |
| `results/` | The output of each query as a CSV file |
| `dashboard/superstore_dashboard.pbix` | Power BI dashboard with a what-if sales growth slider |
| `presentation/superstore_presentation.pptx` | Slides summarising the project |
| `sales_forecast.ipynb` | Forecasts monthly sales in Python (Holt-Winters) |
| `make_charts.py` | Draws the charts below from the SQL results |
| `data/superstore_sales.csv` | The dataset |

## Data Preparation
- Loaded dates written as month/day/year using PostgreSQL's MDY date style.
- Corrected the region name "Prarie" to "Prairie" (1,706 rows).
- Removed a broken "ª" character from 474 product names (it replaced the ™ symbol in the original file).
- 63 rows have no product base margin. This column is not used in the analysis, so the rows were kept.

## Power BI Dashboard
![Power BI dashboard](images/powerbi.png)

- **KPI cards:** profit margin, total profit, total sales and number of orders, built with DAX measures (`SUM`, `DIVIDE`, `DISTINCTCOUNT`).
- **Charts:** sales by quarter, and profit by product sub-category (tables and bookcases show a loss).
- **What-if slider:** choose a sales growth % (shown at 25% above). Five visuals update with it.
  - **Expected Sales card:** growth applied to all sales. 10% takes total sales from $14.92M to $16.41M.
  - **Three donut charts (scenario: grow high-margin products only):** growth is applied to Technology and Office Supplies, while loss-making Furniture stays the same. The donuts show scenario sales by category, scenario profit by category and scenario profit by customer segment. At 25% growth, profit rises from $1.52M to $1.87M and Furniture's share of profit falls from 7.7% to 6.3%.

```
Expected Sales  = [Total Sales] * (1 + growth % / 100)
Scenario Profit = sum over categories of profit * (1 + growth % / 100),
                  except Furniture, which keeps its current profit
```

The slider is a simple "what if" calculation, not a prediction. The prediction is in the Sales Forecast section below.

## Key Findings
1. **Total sales were $14.9 million with $1.52 million profit, a 10.2% profit margin.** Sales were highest in 2009 ($4.2M) and the margin dropped to 9.2% in 2012.
2. **Technology is the biggest and most profitable category**: $6.0M in sales at a 14.8% margin.
3. **Furniture sells well but barely makes money**: $5.2M in sales at only a 2.3% margin. **Tables lost $99,063 and bookcases lost $33,582** over the four years.
4. **Binders and binder accessories are the hidden winner**, earning $307,413 profit at a 30.1% margin, almost as much profit as the much larger telephones category.
5. **Bigger discounts cut profit:** the margin falls from 12.6% with no discount to 7.8% when the discount is 6% or more.
6. **The West region has the highest sales ($3.6M) but a below-average margin (8.3%)**, while Ontario and the Prairie region both earn 11.3%.
7. **Corporate customers bring in the most sales ($5.5M, 37% of the total).**
8. **Some best-selling products lose money**, such as the Polycom ViewStation videoconferencing unit (2nd highest sales, -$17,771 profit) and the Canon imageCLASS 2200 copier (-$31,886).

![Profit by sub-category](images/profit_by_sub_category.png)
![Sales by category](images/sales_by_category.png)
![Margin by discount](images/margin_by_discount.png)

## Sales Forecast
I trained three methods on 2009-2011 and tested them on 2012, which the models had not seen.

| Method | Average error (MAPE) on 2012 |
|---|---|
| Holt-Winters | 12.1% |
| Average of the last 12 months | 13.0% |
| Same month last year | 18.5% |

Using Holt-Winters on all 48 months, the forecast for January to June 2013 is about **$1.75 million**. The model is only slightly better than a simple average, because monthly sales have a weak seasonal pattern.

![Sales forecast](images/sales_forecast.png)

## Recommendations
- Review the pricing, discounts and shipping costs of tables and bookcases, or reduce how many are sold at a loss.
- Limit discounts above 5%, as they cut the profit margin by about a third.
- Promote high-margin products such as binders, labels and envelopes.
- Investigate why margins are lower in the West and Yukon regions (for example, shipping costs).
- Check the pricing of the best-selling products that lose money.

## Limitations
- The data is a sample dataset and ends in 2012.
- The forecast was tested on one year only, and the methods were compared on that same year.
- Profit includes discounts and shipping, but the data does not explain why individual orders made a loss.
