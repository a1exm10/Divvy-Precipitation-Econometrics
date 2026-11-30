# Divvy-Precipitation-Econometrics
# Effect of Daily Precipitation on Chicago Divvy Ridership (2019)

**Authors:** Alex Mogollon, Houston Weathers, Matteo Perez, Liam Harvey, Michael Heiberger [cite: 5, 17, 18]  
**Context:** ECON 11020 Econometrics Empirical Project, University of Chicago[cite: 5, 18]

## Overview
This repository contains the Stata replication code and empirical write-up estimating the causal effect of daily precipitation (in inches) on system-wide daily Divvy bike-share rides across Chicago from **December 31, 2018 through December 31, 2019** ($N = 366$ daily observations)[cite: 5, 7, 17, 18].

## Identification & Empirical Strategy
Using day-to-day meteorological variation conditional on **month fixed effects** and **day-of-week fixed effects** with heteroskedasticity-robust standard errors, we estimate[cite: 5, 7, 17]:

$$\text{total\_rides}_i = \beta_0 + \beta_1 \text{prcp}_i + \gamma \cdot \text{month}_i + \delta \cdot \text{dow}_i + \varepsilon_i$$

- **Outcome:** System-wide daily trips (mean = $10,434.93$, SD = $6,349.94$)[cite: 5, 11].
- **Treatment:** Daily liquid-equivalent precipitation in inches from NOAA's Chicago O'Hare station (mean = $0.138$ in, max = $2.28$ in)[cite: 5, 11, 18].

## Key Findings
- **Baseline Effect:** Each additional inch of precipitation reduces daily ridership by **$\approx 4,399.4$ rides** ($\text{SE} = 417.1$, $t = -10.55$, $p < 0.001$; $R^2 = 0.8622$), or roughly **42%** of average daily volume[cite: 5, 13, 18].
- **Log Specification:** A log-outcome model yields a coefficient of **$-0.4958$** ($\text{SE} = 0.0656$, $t = -7.56$), confirming a ~42%–50% scale drop per inch[cite: 5, 18].
- **Non-Linearity:** Adding `prcp^2` shows a linear term of **$-6,858.3$** ($p < 0.001$) and a positive quadratic term of **$+1,670.6$** ($p = 0.007$), indicating the marginal deterrent effect is sharpest on initial precipitation and diminishes at higher storm levels[cite: 5, 16, 18].
- **Seasonality & Heterogeneity:** Interacting precipitation with a warm-month indicator (April–October) shows a baseline cold-month effect of **$-2,227.9$** ($p = 0.018$) and an additional warm-month deterrent of **$-2,476.0$** ($p = 0.019$), totaling **$\approx -4,704$ rides/inch** during peak riding months[cite: 5, 17, 18].
- **Placebo Check:** A 30-day lag of precipitation (`prcp_lag30`) is statistically insignificant ($+612.2$, $\text{SE} = 408.2$, $t = 1.50$, $p = 0.135$), supporting contemporaneous weather identification rather than seasonal confounding[cite: 5, 15, 18].
- **Measurement Error Note:** Using O'Hare as a citywide proxy for Chicago/lakefront weather likely introduces classical attenuation bias toward zero, making the baseline magnitude conservative[cite: 5, 18].

## Repository Contents
- `replication.do` — Full Stata data-cleaning, merging, summary stats, and regression pipeline[cite: 7, 17].
- `divvy_econometrics_paper.pdf` — Complete empirical paper with tables, figures, robustness checks, and policy/operational takeaways[cite: 5, 18].
