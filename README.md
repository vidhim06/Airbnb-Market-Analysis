# Airbnb India Market Analysis

## Project Overview
An end-to-end data analytics project exploring Airbnb listing data across India to understand market distribution, pricing patterns, amenity availability, and host characteristics.

The project uses Python for data cleaning and exploratory data analysis, MySQL for data analysis, and Power BI for interactive dashboard development.

## Tools & Technologies
- Python (Pandas, NumPy, Matplotlib, Seaborn)
- MySQL
- Power BI
- DAX
- Jupyter Notebook

## Project Workflow
1. Data cleaning and preparation using Python.
2. Exploratory data analysis to identify market trends and patterns.
3. Data storage, transformation, and analysis using MySQL.
4. Interactive dashboard development using Power BI.

## Power BI Dashboard

### 1. Market Overview
![Market Overview](images/market_overview.png)

### 2. Pricing Strategy
![Pricing Strategy](images/pricing_strategy.png)

### 3. Amenities & Pricing
![Amenities & Pricing](images/amenities_pricing.png)

### 4. Host & Listing Quality
![Host & Listing Quality](images/host_listing_quality.png)

## Key Insights
- Himachal Pradesh, Goa, and Uttarakhand account for over half of listings with known state information.
- Listing prices generally increase across higher guest-capacity groups.
- Listings with pools show a higher median price than listings without pools.
- Multi-listing hosts have higher median listing prices, while average ratings are nearly similar across host groups.

## Important Note
This dataset contains listing-level information. The analysis focuses on listing prices and observed patterns, not actual bookings, revenue, or occupancy.

## Project Structure
- `data/` – Cleaned and processed datasets
- `notebooks/` – Python EDA notebook
- `sql/` – SQL analysis queries
- `dashboard/` – Power BI dashboard file
- `images/` – Dashboard screenshots