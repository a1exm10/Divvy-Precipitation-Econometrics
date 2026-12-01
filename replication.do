* Project: Effect of Daily Precipitation on Urban Bike-Share Demand (Chicago Divvy, 2019)
* Authors: Alex Mogollon, Houston Weathers, Matteo Perez, Liam Harvey, Michael Heiberger
* Course: ECON 11020 (University of Chicago)

clear all
set more off

* 1. Aggregate Divvy trips to daily system-wide totals
use "Divvy Data by Date.dta", clear
collapse (sum) total_rides = trips, by(start_date)
save "divvy_daily.dta", replace

* 2. Import and clean NOAA O'Hare daily weather data
import delimited "daily-summaries-2026-05-17T17-42-22.csv", clear
gen start_date = date(date, "YMD")
format start_date %td
keep start_date prcp
save "weather_daily.dta", replace

* 3. Merge and construct analysis variables (N = 366 days: Dec 31, 2018 - Dec 31, 2019)
use "divvy_daily.dta", clear
merge 1:1 start_date using "weather_daily.dta"
keep if _merge == 3
drop _merge

gen month = month(start_date)
gen dow = dow(start_date)
label define dow_lbl 0 "Sun" 1 "Mon" 2 "Tue" 3 "Wed" 4 "Thu" 5 "Fri" 6 "Sat"
label values dow dow_lbl

gen log_rides = log(total_rides)
gen prcp2 = prcp^2
gen warm = (month >= 4 & month <= 10)
gen prcp_warm = prcp * warm

sort start_date
gen prcp_lag30 = prcp[_n-30]
save "final_data.dta", replace

* 4. Summary statistics
summ total_rides prcp, detail
tabstat total_rides, by(month) stat(mean sd n)

* 5. Baseline specification: Month & Day-of-Week Fixed Effects with robust SEs
reg total_rides prcp i.month i.dow, robust

* 6. Robustness & heterogeneity checks
reg log_rides prcp i.month i.dow, robust
reg total_rides prcp i.dow if month >= 6 & month <= 8, robust
reg total_rides prcp i.month i.dow if month >= 4 & month <= 10, robust
reg total_rides prcp_lag30 i.month i.dow, robust
reg total_rides prcp prcp2 i.month i.dow, robust
reg total_rides prcp prcp_warm i.month i.dow, robust
