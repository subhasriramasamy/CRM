-- 1. Add Primary Keys to Dimension & Fact tables
ALTER TABLE dim_accounts    ADD PRIMARY KEY (account);
ALTER TABLE dim_products    ADD PRIMARY KEY (product);
ALTER TABLE dim_sales_teams ADD PRIMARY KEY (sales_agent);
ALTER TABLE fact_sales_pipeline ADD PRIMARY KEY (opportunity_id);

-- 2. Add Foreign Keys to connect the Fact table to the Dimensions (Star Schema)
ALTER TABLE fact_sales_pipeline
    ADD CONSTRAINT fk_account
    FOREIGN KEY (account) REFERENCES dim_accounts(account);

ALTER TABLE fact_sales_pipeline
    ADD CONSTRAINT fk_product
    FOREIGN KEY (product) REFERENCES dim_products(product);

ALTER TABLE fact_sales_pipeline
    ADD CONSTRAINT fk_sales_agent
    FOREIGN KEY (sales_agent) REFERENCES dim_sales_teams(sales_agent);