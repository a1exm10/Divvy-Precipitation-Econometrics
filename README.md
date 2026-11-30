# Divvy-Precipitation-Econometrics
# Effect of Daily Precipitation on Chicago Divvy Ridership (2019)

**Authors:** Alex Mogollon, Houston Weathers, Matteo Perez, Liam Harvey, Michael Heiberger  
**Context:** ECON 11020 Econometrics Empirical Project, University of Chicago

## Overview
This repository contains the Stata replication code and empirical write-up estimating the causal effect of daily precipitation (in inches) on system-wide daily Divvy bike-share rides across Chicago from **December 31, 2018 through December 31, 2019** ($N = 366$ daily observations).

## Identification & Empirical Strategy

We estimate the following model to identify the causal effect of daily precipitation on total Divvy rides across all Chicago stations:

$$y_i = \beta_0 + \beta_1 \cdot \text{precipitation}_i + \gamma \cdot \text{month}_i + \delta \cdot \text{day}_i + \varepsilon_i$$
[cite: 5]

- **$y_i$**:  The total daily Divvy rides taken across all stations on day $i$[cite: 5].
- **$\beta_0$**:  Represents average daily rides on a dry Sunday in January (the base case when all dummy variables equal zero)[cite: 5].
- **$\beta_1$**:  Our coefficient of interest on precipitation, expected to be negative because higher precipitation reduces total rides taken that day[cite: 5].
- **$\text{precipitation}_i$**:  Total daily precipitation in inches (liquid-equivalent) on day $i$ from NOAA's Chicago O'Hare station; after conditioning on month and day-of-week fixed effects, remaining day-to-day variation within a month and day of the week is plausibly driven by exogenous weather systems[cite: 5].
- **$\gamma \cdot \text{month}_i$**:  A set of monthly fixed effects absorbing systematic seasonal variation in ridership unrelated to weather (such as January naturally having fewer riders than July regardless of precipitation)[cite: 5].
- **$\delta \cdot \text{day}_i$**:  A set of day-of-week fixed effects absorbing consistent differences in ridership across weekdays and weekends[cite: 5].
- **$\varepsilon_i$**:  The error term capturing all other factors affecting ridership on day $i$ not included in the model
- **Methodological Notes**:  Regressions are estimated using heteroskedasticity-robust standard errors given we expect ridership variance to be higher during warmer/peak months when ride volume is larger[cite: 5]. We acknowledge the limitation of utilizing weather data centered around one location in the city, and chose O’Hare's NOAA station given it holds the most comprehensive data, and because it is used as a proxy for Chicago weather forecasts, exactly those used by riders use to make biking decisions.  

## Key Findings
- **Baseline Effect:** Each additional inch of precipitation reduces daily ridership by **$\approx 4,399.4$ rides** ($\text{SE} = 417.1$, $t = -10.55$, $p < 0.001$; $R^2 = 0.8622$), or roughly **42%** of average daily volume.
- **Log Specification:** A log-outcome model yields a coefficient of **$-0.4958$** ($\text{SE} = 0.0656$, $t = -7.56$), confirming a ~42%–50% scale drop per inch.
- **Non-Linearity:** Adding `prcp^2` shows a linear term of **$-6,858.3$** ($p < 0.001$) and a positive quadratic term of **$+1,670.6$** ($p = 0.007$), indicating the marginal deterrent effect is sharpest on initial precipitation and diminishes at higher storm levels.
- **Seasonality & Heterogeneity:** Interacting precipitation with a warm-month indicator (April–October) shows a baseline cold-month effect of **$-2,227.9$** ($p = 0.018$) and an additional warm-month deterrent of **$-2,476.0$** ($p = 0.019$), totaling **$\approx -4,704$ rides/inch** during peak riding months.
- **Placebo Check:** A 30-day lag of precipitation (`prcp_lag30`) is statistically insignificant ($+612.2$, $\text{SE} = 408.2$, $t = 1.50$, $p = 0.135$), supporting contemporaneous weather identification rather than seasonal confounding.
- **Measurement Error Note:** Using O'Hare as a citywide proxy for Chicago/lakefront weather likely introduces classical attenuation bias toward zero, making the baseline magnitude conservative.

## Repository Contents
- `replication.do` — Full Stata data-cleaning, merging, summary stats, and regression pipeline.
- `divvy_econometrics_paper.pdf` — Complete empirical paper with tables, figures, robustness checks, and policy/operational takeaways.
