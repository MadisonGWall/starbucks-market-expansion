# Starbucks Market Expansion

![R](https://img.shields.io/badge/R-276DC3?style=flat&logo=r&logoColor=white)
![tidyverse](https://img.shields.io/badge/tidyverse-1A162D?style=flat)
![sf](https://img.shields.io/badge/sf-Spatial%20Analysis-43853D?style=flat)
![Census](https://img.shields.io/badge/Data-U.S.%20Census-355C7D?style=flat)

An independent geospatial and statistical analysis of **24,084 Starbucks and Dunkin’ locations** to investigate competitive positioning and identify potential U.S. expansion markets.

I integrated retail and Census datasets, developed county-level market segments, and used population-adjusted Poisson regression to compare observed store counts against model estimates.

[Full portfolio case study](https://madison-portfolio-sepia.vercel.app/work/starbucks/)

## Dataset

| Retail locations | Modeled counties | Variables |
| ---: | ---: | ---: |
| 24,084 | 426 | 25 |

The analysis combines historical coffee-chain locations with U.S. Census demographic and geographic data, including population, household income, education and commuting characteristics.

## Technologies

- **Programming and data transformation:** R, tidyverse
- **Geospatial processing:** sf, geocoding, spatial joins
- **Data acquisition:** U.S. Census API, tidycensus, CSV and RDS files
- **Statistical modeling:** Poisson regression, population adjustment, residual analysis
- **Reporting:** HTML research report, GitHub Pages (published report)

## The Process

### 1. Data engineering

- Integrated retail locations with county-level demographic data from multiple sources.
- Used two stages of geocoding to improve geographic coverage.
- Assigned locations to county boundaries using spatial joins, enabling aggregation at a consistent geographic level.
- Combined store counts and Census variables into a county-level dataset for analysis and modeling.

The main engineering decision was to transform individual store locations and demographic data measured at different levels into a consistent county-level analytical dataset.

### 2. Exploratory analysis

- Defined relative store share as Starbucks locations divided by the combined count of Starbucks and Dunkin’ locations in each county.
- Developed rule-based market segments to distinguish Starbucks-dominant, Dunkin’-dominant and competitive markets.
- Compared regional patterns and explored demographic characteristics associated with Starbucks' presence.

### 3. Statistical modeling

- Used Poisson regression to model Starbucks store counts while adjusting for population and other county characteristics.
- Compared fitted store counts with observed counts to identify counties with positive model-estimated store gaps.
- Interpreted model estimates alongside competitive positioning rather than using competitor presence as the sole basis for expansion.

### Workflow

```mermaid
flowchart TD
    A[Retail location data] --> B[Geocoding]
    C[County boundaries and Census data] --> D[County-level integration]
    B --> D
    D --> E[Market segmentation and EDA]
    D --> F[Population-adjusted Poisson regression]
    E --> G[Market opportunity screening]
    F --> G
    G --> H[HTML research report]
```

## Key Findings

| Finding | Implication |
| --- | --- |
| 58% of competitive battleground counties were in the South | Competitive intensity differs substantially by region. |
| Five of the ten largest estimated store gaps were in the West | Established regions may warrant further investigation. |
| Approximately 123 fewer stores than estimated across Alameda, Santa Clara and San Francisco counties | The Bay Area is a candidate for more detailed feasibility analysis. |

The findings shifted my initial focus from competitive Southern markets toward selected Western markets. The model is a screening tool, not proof of unmet demand or a forecast of profitable new locations.

## Repository Structure

<!-- DRAFT-->

```text
starbucks-market-expansion/
├── data/
│   ├── raw/                 # Original source datasets
│   ├── reference/           # Census variables, boundaries, cached RDS data
│   └── processed/           # Cleaned and joined analytical datasets
├── src/
│   ├── data_cleaning/       # Existing cleaning and geocoding scripts
│   └── modeling/            # Model scripts, if available separately
├── reports/                 # Editable report source, if available
├── docs/                    # Published HTML report and required assets
│   └── index.html
├── README.md
└── .gitignore
```

## Running the Project

### View the existing report locally

Clone the repository:

```bash
git clone https://github.com/MadisonGWall/starbucks-market-expansion.git
cd starbucks-market-expansion
```

Open the existing root-level `index.html` in a browser. Alternatively, if Python 3 is installed, serve the repository using:

```bash
python3 -m http.server 8000
```

Open http://localhost:8000/ in your browser. After the proposed move to `docs/`, run `python3 -m http.server 8000 --directory docs` instead.

### Reproduce the analysis

<!-- DRAFT: Verify the actual dependency list, R version, data files, credentials, script execution order and report rendering command -->

R and an R development environment such as RStudio are required to rerun the analysis. Install the confirmed package dependencies; the following is a starting point based on the documented methods:

```r
install.packages(c("tidyverse", "sf", "tidycensus"))
```

1. Obtain the required retail location datasets and Census reference data using the original documented sources.
2. Configure any Census or geocoding credentials required by the original scripts. Do not commit API keys to GitHub.
3. Run the data-cleaning and geocoding scripts in dependency order.
4. Prepare the county-level analytical dataset.
5. Run the exploratory analysis and Poisson regression.
6. Render the original report from its editable source, if available.

For the final repository, specify the exact script filenames, execution commands, source URLs and expected outputs here. If an `renv.lock` file is added and tested, replace the manual package installation instructions with `renv::restore()`.

## Deployment

The HTML research report can be hosted directly through GitHub Pages; the R analysis does not run on GitHub Pages.

For the proposed repository organization:

1. Put the rendered `index.html` and all required assets under `docs/`.
2. In GitHub, open **Settings → Pages**.
3. Choose **Deploy from a branch**, selecting `main` and `/docs`.
4. Save, wait for deployment, and verify the report and its charts load at the published address.

The expected project-site address is https://madisongwall.github.io/starbucks-market-expansion/. Verify it after deployment. The previously listed address used `/coffee-chains/`; check any resume and portfolio links before replacing or retiring the old site path.

## Limitations and Future Improvements

- Historical store locations do not necessarily reflect the present-day market.
- Store share measures location counts, not revenue, transactions or consumer market share.
- Observational associations cannot establish causation.
- Estimated store gaps do not establish demand, commercial viability or profitability.
- Future work could incorporate current foot traffic, rent, operating costs and sales estimates, as well as additional validation of the model.
- Improving reproducibility with a recorded R environment, documented data sources and a tested execution sequence would make the analysis easier to rerun.

## Data Sources

<!-- DRAFT: Add dataset links and specific Census tables/years from the project files. -->

- Retail location datasets: Starbucks and Dunkin’ store records used in the original analysis.
- U.S. Census Bureau: demographic and geographic reference data.

