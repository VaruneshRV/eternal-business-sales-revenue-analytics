/*
ETERNAL / ZOMATO SALES ANALYTICS PORTFOLIO
PostgreSQL starter script
Dataset: Salvirt_B2B_Sales_Opportunities.csv (448 rows, semicolon-delimited)
IMPORTANT:
- This is a separate anonymised B2B opportunity dataset, NOT Eternal/Zomato CRM data.
- It contains Won/Lost outcomes but no deal value, opportunity dates, pipeline stages,
  campaign spend, sales targets, or actual revenue. Do not invent those measures.
- Import the CSV into the table below using pgAdmin's Import/Export:
  Format = CSV | Header = Yes | Delimiter = ; | Quote = "
- The generated Opportunity_ID is a database row ID, not a source-system ID.
*/

-- 1. Create the raw opportunity table.
DROP TABLE IF EXISTS salvirt_opportunities;

CREATE TABLE salvirt_opportunities (
    opportunity_id BIGSERIAL PRIMARY KEY,
    product TEXT,
    seller TEXT,
    authority TEXT,
    comp_size TEXT,
    competitors TEXT,
    purch_dept TEXT,
    partnership TEXT,
    budgt_alloc TEXT,
    forml_tend TEXT,
    rfi TEXT,
    rfp TEXT,
    growth TEXT,
    posit_statm TEXT,
    source TEXT,
    client TEXT,
    scope TEXT,
    strat_deal TEXT,
    cross_sale TEXT,
    up_sale TEXT,
    deal_type TEXT,
    needs_def TEXT,
    att_t_client TEXT,
    status TEXT
);

-- After creating the table, import the CSV through pgAdmin.
-- In pgAdmin: right-click table > Import/Export Data > Import.
-- Select the CSV in 01_Raw_Data and set the delimiter to semicolon (;).

-- 2. Validate row count and outcome labels.
SELECT COUNT(*) AS total_opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'lost') AS lost
FROM salvirt_opportunities;

-- 3. Overall win rate.
SELECT
    COUNT(*) AS total_opportunities,
    COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won_opportunities,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
        / NULLIF(COUNT(*), 0), 2
    ) AS win_rate_pct
FROM salvirt_opportunities;

-- 4. Seller performance.
SELECT seller,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'lost') AS lost,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY seller
ORDER BY opportunities DESC;

-- 5. Lead-source performance (not marketing ROI; spend data is unavailable).
SELECT source,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY source
ORDER BY win_rate_pct DESC, opportunities DESC;

-- 6. Client relationship segmentation.
SELECT client,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY client
ORDER BY opportunities DESC;

-- 7. Company-size segmentation.
SELECT comp_size,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY comp_size
ORDER BY opportunities DESC;

-- 8. Combined client type and company-size segmentation.
SELECT client, comp_size,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY client, comp_size
ORDER BY opportunities DESC;

-- 9. Competitor presence and outcome.
SELECT competitors,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY competitors
ORDER BY opportunities DESC;

-- 10. Deal-type analysis.
SELECT deal_type,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY deal_type
ORDER BY opportunities DESC;

-- 11. Cross-sell opportunity outcomes.
SELECT cross_sale,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY cross_sale
ORDER BY opportunities DESC;

-- 12. Up-sell opportunity outcomes.
SELECT up_sale,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY up_sale
ORDER BY opportunities DESC;

-- 13. Growth category and opportunity outcome.
SELECT growth,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY growth
ORDER BY opportunities DESC;

-- 14. Product performance.
SELECT product,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY product
ORDER BY opportunities DESC;

-- 15. Purchasing department analysis.
SELECT purch_dept,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY purch_dept
ORDER BY opportunities DESC;

-- 16. Seller x lead-source performance.
SELECT seller, source,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY seller, source
HAVING COUNT(*) >= 3
ORDER BY opportunities DESC;

-- 17. Strategic-deal flag and outcome.
SELECT strat_deal,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY strat_deal
ORDER BY opportunities DESC;

-- 18. Tender participation and outcome.
SELECT forml_tend,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY forml_tend
ORDER BY opportunities DESC;

-- 19. RFI / RFP involvement.
SELECT rfi, rfp,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY rfi, rfp
ORDER BY opportunities DESC;

-- 20. Data-quality check: blank fields and unexpected status values.
SELECT
    COUNT(*) FILTER (WHERE NULLIF(TRIM(product), '') IS NULL) AS blank_product,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(seller), '') IS NULL) AS blank_seller,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(source), '') IS NULL) AS blank_source,
    COUNT(*) FILTER (WHERE LOWER(TRIM(status)) NOT IN ('won', 'lost')
                      OR status IS NULL) AS invalid_status
FROM salvirt_opportunities;

-- 21. Outcome summary by authority.
SELECT authority,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY authority
ORDER BY opportunities DESC;

-- 22. Outcome summary by budget-allocation category.
-- Categories only: no numeric deal value or budget amount is supplied.
SELECT budgt_alloc,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY budgt_alloc
ORDER BY opportunities DESC;

-- 23. Outcome summary by customer-attitude category.
SELECT att_t_client,
       COUNT(*) AS opportunities,
       COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won')
             / NULLIF(COUNT(*), 0), 2) AS win_rate_pct
FROM salvirt_opportunities
GROUP BY att_t_client
ORDER BY opportunities DESC;

-- 24. Ranked source performance (minimum sample size = 10).
WITH source_kpis AS (
    SELECT source,
           COUNT(*) AS opportunities,
           COUNT(*) FILTER (WHERE LOWER(TRIM(status)) = 'won') AS won
    FROM salvirt_opportunities
    GROUP BY source
)
SELECT source, opportunities, won,
       ROUND(100.0 * won / NULLIF(opportunities, 0), 2) AS win_rate_pct,
       RANK() OVER (ORDER BY won::NUMERIC / NULLIF(opportunities, 0) DESC) AS win_rate_rank
FROM source_kpis
WHERE opportunities >= 10
ORDER BY win_rate_rank, opportunities DESC;

-- END
