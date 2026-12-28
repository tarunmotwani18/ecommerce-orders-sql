# E-commerce orders analysis in SQL

I used SQL to answer four business questions about marketplace orders:

1. How did orders and revenue change by month?
2. Which product categories brought in the most revenue?
3. How many customers ordered more than once?
4. Did late deliveries get worse reviews?

## Data

Brazilian E-Commerce Public Dataset by Olist, published on Kaggle. It contains anonymised real marketplace orders from 2016 to 2018, so it shows how the business worked then, not current trading. Licence: CC BY-NC-SA 4.0. I did not collect this data.

The main tables I used are orders, order items, products, product category translation, customers and order reviews.

## How I defined things

- Revenue is the item price in order items. I left freight out, so this is product revenue, not everything the customer paid.
- I only counted delivered orders, because cancelled or unfinished orders should not count as sales.
- A repeat customer is a customer_unique_id with more than one delivered order. The customer_id in this dataset changes per order, so it cannot be used for repeat buying.

## Findings

- Monthly product revenue grew from about R$112k in January 2017 to a peak of about R$988k in November 2017. In 2018 it stayed high, roughly R$826k to R$978k a month from January to August.
- Health and beauty was the largest category by product revenue, at about R$1.23 million, followed by watches and gifts and bed, bath and table.
- Only 2,801 of 93,358 customers, about 3.0%, placed more than one delivered order. Repeat buying was rare in this period.
- Late deliveries had much worse reviews: 2.27 out of 5 on average, compared with 4.29 for orders delivered on time or early. An order counts as late if it arrived after the promised day.
- The main results are in `results/summary.md`. I ran the queries in SQLite.

## Limits

- The data is from Brazil in 2016-2018, so the patterns may not match Germany today.
- The dataset does not properly record product returns, so I did not analyse returns.
- Review scores show association, not proof that late delivery caused a bad review.

## What I would improve

- Add a simple Tableau view of monthly revenue and category revenue.
- Check whether repeat customers spend more per order than one-time customers.

I'm still improving this project. If you spot a better way to answer one of these questions, suggestions are welcome.
