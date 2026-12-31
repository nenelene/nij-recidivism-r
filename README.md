# Parole Recidivism in Georgia: an R Portfolio Project

Sydney Thompson · Purdue University (Psychology; Law & Society, Philosophy)

## Data
NIJ Recidivism Forecasting Challenge, full dataset: 25,835 people released from Georgia prisons to parole supervision, 2013-2015 (Georgia Dept. of Community Supervision / GCIC). 54 fields: demographics, prison and criminal history, supervision activity, and rearrest within years 1, 2 and 3.
Source: https://nij.ojp.gov/funding/recidivism-forecasting-challenge · Codebook in docs/.

## Questions
1. How well does Georgia's first parole risk score predict rearrest within 3 years?
2. Which prior-history and supervision factors predict rearrest beyond the risk score?
3. Does the risk score perform equally well across groups (calibration and error rates)?
4. When does rearrest happen across the three years?

## Layout
- data/      raw CSV (never edited by hand)
- R/         cleaning script
- analysis.qmd  the write-up (renders to HTML)
- docs/      codebook

## Run it
Open nij-recidivism-r.Rproj in RStudio, run R/01_clean.R, then render analysis.qmd.
