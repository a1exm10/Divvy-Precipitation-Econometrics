# Effect of Daily Precipitation on Chicago Divvy Ridership (2019)

**Authors:** Alex Mogollon, Houston Weathers, Matteo Perez, Liam Harvey, Michael Heiberger  
**Context:** ECON 11020 Econometrics Empirical Project, University of Chicago

## Overview
This repository contains the Stata replication code and empirical write-up estimating the causal effect of daily precipitation (in inches) on system-wide daily Divvy bike-share rides across Chicago from **December 31, 2018 through December 31, 2019** ($N = 366$ daily observations).

## Identification & Empirical Strategy

We estimate the following model to identify the causal effect of daily precipitation on total Divvy rides across all Chicago stations:

$$y_i = \beta_0 + \beta_1 \cdot \text{precipitation}_i + \gamma \cdot \text{month}_i + \delta \cdot \text{day}_i + \varepsilon_i$$


- **$y_i$**:  The total daily Divvy rides taken across all stations on day $i$
- **$\beta_0$**:  Represents average daily rides on a dry Sunday in January (the base case when all dummy variables equal zero)
- **$\beta_1$**:  Our coefficient of interest on precipitation, expected to be negative because higher precipitation reduces total rides taken that day
- **$\text{precipitation}_i$**:  Total daily precipitation in inches (liquid-equivalent) on day $i$ from NOAA's Chicago O'Hare station; after conditioning on month and day-of-week fixed effects, remaining day-to-day variation within a month and day of the week is plausibly driven by exogenous weather systems
- **$\gamma \cdot \text{month}_i$**:  A set of monthly fixed effects absorbing systematic seasonal variation in ridership unrelated to weather (such as January naturally having fewer riders than July regardless of precipitation)
- **$\delta \cdot \text{day}_i$**:  A set of day-of-week fixed effects absorbing consistent differences in ridership across weekdays and weekends.
- **$\varepsilon_i$**:  The error term capturing all other factors affecting ridership on day $i$ not included in the model
- **Methodological Notes**:  Regressions are estimated using heteroskedasticity-robust standard errors given we expect ridership variance to be higher during warmer/peak months when ride volume is larger. We acknowledge the limitation of utilizing weather data centered around one location in the city, and chose O’Hare's NOAA station given it holds the most comprehensive data, and because it is used as a proxy for Chicago weather forecasts, exactly those used by riders use to make biking decisions.  

## Key Findings
- **Baseline Effect:** Each additional inch of precipitation reduced daily ridership by **$\approx 4,399.4$ rides** ($\text{SE} = 417.1$, $t = -10.55$, $p < 0.001$; $R^2 = 0.8622$), or roughly **42%** of average daily volume.
- **Log Specification:** A logarithmic model yields a coefficient of **$-0.4958$** ($\text{SE} = 0.0656$, $t = -7.56$), affirming a ~50% scale drop per inch.
- **Non-Linearity:** Adding `prcp^2` term revealed a linear coefficient of **$-6,858.3$** ($p < 0.001$) as well as a positive quadratic term of **$+1,670.6$** ($p = 0.007$), suggesting the marginal effect may be sharpest on initial precipitation and diminish at higher storm levels.
- **Seasonality & Heterogeneity:** By interacting precipitation with a warm-month indicator (April–October), a baseline cold-month effect of **$-2,227.9$** ($p = 0.018$) and an additional warm-month deterrent of **$-2,476.0$** ($p = 0.019$) are captured, totaling **$\approx -4,704$ rides/inch** during peak riding months.
- **Placebo Check:** A regression ran with a 30-day time lag of precipitation (`prcp_lag30`) returned statistically insignificant results of ($+612.2$, $\text{SE} = 408.2$, $t = 1.50$, $p = 0.135$), supporting our model's ability to capture weather identification rather than seasonal confounding.

## Data & Reproducibility

### Raw Data Structure & Merge Pipeline
- **Divvy Ridership Data (`Divvy Data by Date.dta`):** Raw trip logs partitioned by `start_date`, `usertype`, `gender`, and `birthyear` (306,747 rows) are collapsed via `collapse (sum) trips, by(start_date)` into total system-wide daily trips (`total_rides`).
- **NOAA Weather Data (`Ohare_weather.csv`):** Daily meteorological records from NOAA's Chicago O'Hare International Airport station (`USW00094846`) are converted from string dates (`YMD`) to Stata numeric dates (`%td`), retaining daily liquid-equivalent precipitation (`prcp`, capturing rain, snow, sleet, and other liquid-equivalent precipitation in inches).
- **Final Merged Sample (`final_data.dta`):** A `1:1` merge on `start_date` yields **$N = 366$ matched daily observations** spanning **December 31, 2018 through December 31, 2019**.

### Measurement Error & Attenuation Bias
- **Single-Station Spatial Proxy:** Weather is measured at O'Hare Airport on Chicago's northwest edge, whereas Divvy trips occur across the entire city—including downtown and along the lakefront, where localized precipitation can differ from O'Hare.
- **Classical Attenuation Toward Zero:** Because O'Hare overstates precipitation on some days and understates it on others without systematic directional bias across the year, this spatial mismatch introduces classical random measurement error in the explanatory variable, biasing $\hat{\beta}_1$ toward zero and making our estimated deterrent effect a conservative lower bound.

## Repository Contents
- `replication.do` — Full Stata data-cleaning, merging, summary stats, and regression pipeline.
- `Econometrics-Divvy-Causal-Analysis.pdf` — Complete empirical paper with tables, figures, robustness checks, and policy/operational takeaways.
