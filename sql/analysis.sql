
-- =========================================
-- AIRBNB INDIA MARKET ANALYSIS
-- SQL BUSINESS ANALYSIS
-- =========================================

USE airbnb_analysis;


-- =========================================
-- 1. MARKET OVERVIEW
-- Business Question:
-- Which states have the highest concentration
-- of Airbnb listings?
-- =========================================

SELECT
    state_clean,
    COUNT(*) AS total_listings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM airbnb_listings
         WHERE state_clean IS NOT NULL),
        2
    ) AS listing_percentage
FROM airbnb_listings
WHERE state_clean IS NOT NULL
GROUP BY state_clean
ORDER BY total_listings DESC;

-- =========================================
-- 2. CITY-LEVEL LISTING DISTRIBUTION
-- Business Question:
-- Which cities have the highest number of listings?
-- =========================================

SELECT
    city_clean,
    COUNT(*) AS total_listings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM airbnb_listings
         WHERE city_clean IS NOT NULL),
        2
    ) AS listing_percentage
FROM airbnb_listings
WHERE city_clean IS NOT NULL
GROUP BY city_clean
ORDER BY total_listings DESC
LIMIT 15;

-- =========================================
-- 3. CITY-LEVEL PRICING ANALYSIS
-- Business Question:
-- Which cities have higher typical listing prices?
-- Only cities with at least 10 listings are included.
-- =========================================

SELECT
    city_clean,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price
FROM airbnb_listings
WHERE city_clean IS NOT NULL
GROUP BY city_clean
HAVING COUNT(*) >= 10
ORDER BY average_price DESC;


-- Median listing price by city
-- Include cities with at least 10 listings

WITH ranked_prices AS (
    SELECT
        city_clean,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY city_clean
            ORDER BY price
        ) AS row_num,
        COUNT(*) OVER (
            PARTITION BY city_clean
        ) AS city_count
    FROM airbnb_listings
    WHERE city_clean IS NOT NULL
),
city_medians AS (
    SELECT
        city_clean,
        MAX(city_count) AS total_listings,
        ROUND(AVG(price), 2) AS median_price
    FROM ranked_prices
    WHERE row_num IN (
        FLOOR((city_count + 1) / 2),
        FLOOR((city_count + 2) / 2)
    )
    GROUP BY city_clean
)
SELECT
    city_clean,
    total_listings,
    median_price
FROM city_medians
WHERE total_listings >= 10
ORDER BY median_price DESC;

-- =========================================
-- 4. GUEST CAPACITY AND PRICING
-- Business Question:
-- How does listing price vary by guest capacity?
-- =========================================

SELECT
    CASE
        WHEN guests BETWEEN 1 AND 2 THEN '1-2 Guests'
        WHEN guests BETWEEN 3 AND 4 THEN '3-4 Guests'
        WHEN guests BETWEEN 5 AND 8 THEN '5-8 Guests'
        WHEN guests BETWEEN 9 AND 16 THEN '9-16 Guests'
    END AS guest_group,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price
FROM airbnb_listings
WHERE guests BETWEEN 1 AND 16
GROUP BY guest_group
ORDER BY MIN(guests);

-- =========================================
-- 5. AMENITIES AND PRICING
-- Business Question:
-- How do listing prices differ based on amenities?
-- =========================================

SELECT
    has_pool,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(
        (SELECT AVG(price)
         FROM airbnb_listings
         WHERE has_pool = 1)
        -
        (SELECT AVG(price)
         FROM airbnb_listings
         WHERE has_pool = 0),
        2
    ) AS price_difference
FROM airbnb_listings
GROUP BY has_pool;

-- Business Question:
-- Do listings with a kitchen have higher average prices
-- than listings without a kitchen?

SELECT
    has_kitchen,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(
        AVG(price) -
        (SELECT AVG(price)
         FROM airbnb_listings
         WHERE has_kitchen = 0),
        2
    ) AS difference_from_no_kitchen
FROM airbnb_listings
GROUP BY has_kitchen;

-- =========================================
-- 6. HOST AND LISTING QUALITY
--
-- Business Questions:
-- 1. Do multi-listing hosts have higher-priced
--    listings than single-listing hosts?
-- 2. Do multi-listing hosts receive more reviews
--    and better ratings?
-- =========================================

SELECT
    is_multi_listing_host,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(
        AVG(price) -
        (SELECT AVG(price)
         FROM airbnb_listings
         WHERE is_multi_listing_host = 0),
        2
    ) AS difference_from_single_host
FROM airbnb_listings
GROUP BY is_multi_listing_host;