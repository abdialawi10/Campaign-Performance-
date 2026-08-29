-- Campaign performance analysis
-- SQLite / PostgreSQL-friendly syntax

SELECT
    channel,
    ROUND(SUM(spend), 2) AS total_spend,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(conversions) AS conversions,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS roas,
    ROUND(SUM(spend) / NULLIF(SUM(conversions), 0), 2) AS cpa
FROM campaign_performance
GROUP BY channel
ORDER BY roas DESC;

-- Identify campaigns that deserve budget reallocation
SELECT
    campaign,
    channel,
    ROUND(SUM(spend), 2) AS spend,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS roas,
    ROUND(SUM(spend) / NULLIF(SUM(conversions), 0), 2) AS cpa
FROM campaign_performance
GROUP BY campaign, channel
HAVING SUM(spend) > 1000
ORDER BY roas DESC;
