SELECT
    deal_stage,
    COUNT(*) AS total_deals,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_pipeline,
    COALESCE(SUM(close_value), 0) AS total_revenue,
    ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN close_value END)::numeric, 2) AS avg_won_deal_size,
    ROUND(AVG((close_date::date - engage_date::date))::numeric, 1) AS avg_sales_cycle_days
FROM fact_sales_pipeline
GROUP BY deal_stage
ORDER BY total_deals DESC;

WITH rep_metrics AS (
    SELECT
        t.regional_office,
        t.manager,
        f.sales_agent,
        COUNT(*) FILTER (WHERE f.deal_stage IN ('Won', 'Lost')) AS closed_deals,
        COUNT(*) FILTER (WHERE f.deal_stage = 'Won') AS won_deals,
        SUM(CASE WHEN f.deal_stage = 'Won' THEN f.close_value ELSE 0 END) AS total_won_revenue,
        ROUND(AVG(CASE WHEN f.deal_stage = 'Won' THEN (f.close_date::date - f.engage_date::date) END)::numeric, 1) AS avg_days_to_win
    FROM fact_sales_pipeline f
    JOIN dim_sales_teams t ON f.sales_agent = t.sales_agent
    GROUP BY t.regional_office, t.manager, f.sales_agent
)
SELECT
    regional_office,
    manager,
    sales_agent,
    closed_deals,
    won_deals,
    ROUND(100.0 * won_deals / NULLIF(closed_deals, 0), 2) AS win_rate_pct,
    total_won_revenue,
    avg_days_to_win,
    RANK() OVER (PARTITION BY regional_office ORDER BY total_won_revenue DESC) AS region_rev_rank
FROM rep_metrics
ORDER BY regional_office, region_rev_rank;


SELECT
    p.series,
    p.product,
    p.sales_price AS retail_price,
    COUNT(*) FILTER (WHERE f.deal_stage = 'Won') AS units_won,
    ROUND(AVG(CASE WHEN f.deal_stage = 'Won' THEN f.close_value END)::numeric, 2) AS avg_actual_price,
    ROUND(
        100.0 * (AVG(CASE WHEN f.deal_stage = 'Won' THEN f.close_value END) - p.sales_price) / p.sales_price
    ::numeric, 2) AS avg_variance_vs_retail_pct,
    SUM(CASE WHEN f.deal_stage = 'Won' THEN f.close_value ELSE 0 END) AS total_revenue
FROM fact_sales_pipeline f
JOIN dim_products p ON f.product = p.product
GROUP BY p.series, p.product, p.sales_price
ORDER BY total_revenue DESC;


WITH monthly_rev AS (
    SELECT
        DATE_TRUNC('month', close_date)::date AS close_month,
        COUNT(*) AS won_deals,
        SUM(close_value) AS monthly_revenue
    FROM fact_sales_pipeline
    WHERE deal_stage = 'Won'
    GROUP BY DATE_TRUNC('month', close_date)::date
)
SELECT
    close_month,
    won_deals,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY close_month) AS prev_month_revenue,
    ROUND(
        100.0 * (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY close_month))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY close_month), 0)
    ::numeric, 2) AS mom_growth_pct
FROM monthly_rev
ORDER BY close_month;


SELECT
    COALESCE(a.sector, 'Unassigned / Missing Account') AS sector,
    COUNT(*) AS total_opportunities,
    COUNT(*) FILTER (WHERE f.deal_stage = 'Engaging') AS open_engaging_deals,
    COUNT(*) FILTER (WHERE f.deal_stage = 'Won') AS won_deals,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE f.deal_stage = 'Won')
        / NULLIF(COUNT(*) FILTER (WHERE f.deal_stage IN ('Won', 'Lost')), 0)
    , 2) AS win_rate_pct,
    COALESCE(SUM(CASE WHEN f.deal_stage = 'Won' THEN f.close_value ELSE 0 END), 0) AS total_revenue
FROM fact_sales_pipeline f
LEFT JOIN dim_accounts a ON f.account = a.account
GROUP BY COALESCE(a.sector, 'Unassigned / Missing Account')
ORDER BY total_revenue DESC;