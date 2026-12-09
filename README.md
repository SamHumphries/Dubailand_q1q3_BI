# Dubai real estate market | Q1–Q3 2026

How do Dubai neighbourhoods compare on property prices, rental income and sales activity? This project uses open data dowloaded from [Dubai Land Department](https://dubailand.gov.ae/en/open-data/real-estate-data/#/), PostgreSQL and Power BI to compare areas from January through September 2026. Select an area in the report to see its price and rent per square metre, monthly sales, contract renewals and scheduled housing supply.

![Business Bay dashboard showing monthly sales, estimated rental yield, renewal share and scheduled units](dashboard-business-bay.png)

[Download the Power BI report](Dubai_Real_Estate.pbix) · [Explore the SQL](sql/)

## What the area comparison shows

Business Bay recorded about 7.5 times as many sales as Zaabeel Second, yet their estimated gross rental yields were within 0.06 percentage points. Trade Center First had the highest median sale price and the lowest estimated yield of these four areas. It also had the highest share of renewed contracts.

| Area and dashboard | Sales, Jan–Sep | Median sale price (AED/m²)¹ | Median annual rent (AED/m²) | Estimated gross yield | Renewed contracts |
|---|---:|---:|---:|---:|---:|
| [Business Bay](dashboard-business-bay.png) | 4,955 | 26.50K | 1,191.74 | 4.50% | 40.5% |
| [Zaabeel Second](dashboard-zaabeel-second.png) | 660 | 33.95K | 1,547.62 | 4.56% | 44.1% |
| [Palm Jumeirah](dashboard-palm-jumeirah.png) | 775 | 36.54K | 1,316.53 | 3.60% | 41.6% |
| [Trade Center First](dashboard-trade-center-first.png) | 135 | 39.64K | 833.33 | 2.10% | 72.7% |

¹ Sale prices are rounded as displayed on the dashboard. The sales activity and value cards cover the nine months in the extract.

## How the metrics are calculated

- **Sale price and activity.** The sales views select building and unit sales. PostgreSQL calculates price per m² for each qualifying transaction and takes the median within each area using `PERCENTILE_CONT(0.5)`. In a separate view,we sum sale values and counts transactions by month.
- **Annual rent.** Three quarterly extracts are combined with `UNION ALL`. The rent-price view selects residential registrations covering one property with an area above 1 m², then calculates the median annual rent per m². Areas need more than ten qualifying registrations.
- **Estimated gross rental yield.** Power BI divides median annual rent per m² by median sale price per m². The two medians come from separate rental and sales populations. This area-level estimate excludes vacancies.
- **Rental renewals.** Renewed residential registrations are divided by all qualifying residential registrations in the area.
- **Upcoming units.** The projects view sums units and villas by area and scheduled project end year for projects reporting more than one unit or more than one villa.

## Why area names are standardized before aggregation

The transaction extract records 4,747 qualifying sales under `BUSINESS BAY` and another 208 under `Business Bay`. Grouping the original labels produced two medians for a single dashboard selection. Each area-based SQL view now applies `UPPER(TRIM(area_en))` before grouping.

## Open or reproduce the report

1. To explore the saved report, download the PBIX file and open it in Power BI Desktop. The four linked PNGs above also provide previews.
2. To rebuild the database, create a PostgreSQL database named `dubai_real_estate` and run [01_create_tables.sql](sql/01_create_tables.sql). It creates the `dld` schema and import tables.
3. Obtain the corresponding Dubai Land Department CSV extracts and import them with headers into the matching tables. The table script lists the snapshot filenames. The dashboard uses transactions, projects and the three quarterly rent files. Raw CSVs are excluded from this repository.
4. Run the numbered scripts in [sql/](sql/) from 02 through 07. Script 02 combines the rental extracts. Scripts 03–07 create the five area-level views used by the report.
5. To refresh the report against your database, update the PostgreSQL connection in Power BI Desktop and **Refresh**.
