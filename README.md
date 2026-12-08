# Nutrient Surrogacy Modeling Exploration
The purpose of this repository is for nutrient surrogacy modeling exploration for selected watersheds (Kawa and Kaneohe stream) on Oahu.

Created by: Gabby Tapat

Created on: 2026-12-08

Link to report: https://01a256c5-1f4a-caea-0e5d-c761ead79f88.share.connect.posit.cloud/

Link to data pull for Kawa: https://01a256e0-5e3d-f5fd-43ac-685dd2eeba91.share.connect.posit.cloud/

Link to data pull for Kaneohe: https://01a256d9-2aab-d5a2-5451-926f8c3df122.share.connect.posit.cloud/

**Background:** This project investigates whether nutrient surrogacy models can be developed for TMDL watersheds monitored by the USGS Pacific Islands Water Science Center (PIWSC). For nearly a decade, PIWSC has collected continuous discharge and turbidity data alongside discrete storm-flow, and more recently, baseflow samples for the following constituents: Nitrate plus nitrite (as nitrogen), Organic nitrogen (as nitrogen), Phosphorus, Total ammonia plus organic nitrogen (as nitrogen), and Total nitrogen (nitrate + nitrite + total ammonia + organic nitrogen, as nitrogen). Although other surrogacy studies rely on a broader suite of continuous parameters, PIWSC wants to evaluate the feasibility of building effective nutrient models using only the discharge and turbidity data currently available.

## Data Source
U.S. Geological Survey, 2026, Kaneohe Str blw Kamehameha Hwy, Oahu, 16274100, in USGS Water Data for the Nation: U.S. Geological Survey National Water Information System database, accessed [11/30/2026], at https://doi.org/10.5066/F7P55KJN.

U.S. Geological Survey, 2026,Kawa Str at Kaneohe, Oahu,16265000, in USGS Water Data for the Nation: U.S. Geological Survey National Water Information System database, accessed [11/30/2026], at https://doi.org/10.5066/F7P55KJN.

U.S. Geological Survey, 2026, Discrete sample data for monitoring locations USGS-16274100 and USGS-16265000 USGS Water Data for the Nation: U.S. Geological Survey National Water Information System database, accessed [11/30/2026], at https://doi.org/10.5066/F7P55KJN.

**Disclaimer:** This information is preliminary or provisional and is subject to revision. It is being provided to meet the need for timely best science. The information has not received final approval by the U.S. Geological Survey (USGS) and is provided on the condition that neither the USGS nor the U.S. Government shall be held liable for any damages resulting from the authorized or unauthorized use of the information.

## Repository Structure
- /data/raw is pulled straight from USGS servers (one for continuous data and one for the discrete data)
- /data/processed is used for the modeling.qmd (one for continuous data and one for the discrete data)
- /images -> added a site map for the that's in the modeling.qmd (report)
- /scripts -> data_pull_... for extracting data from USGS servers on the respective station; function.R is for the script that will be later used in the modeling.qmd 
- /outputs -> figures saved from the modeling.qmd

```text
/Tapat_Final_Project
├── /data
│   ├── /kaneohe
│   │   ├── /raw
│   └── kaneohe_cont.rds
│   └── kaneohe_discrete.rds
│   │   ├── /processed
│   └── kaneohe_discrete_filtered.rds 
│   └── kaneohe_wide.rds
│   ├── /kawa
│   │   ├── /raw
│   └── kawa_cont.rds
│   └── kawa_discrete.rds
│   │   ├── /processed 
│   └── kawa_discrete_filtered.rds 
│   └── kawa_wide.rds
├── /images
│   └── Layout.png
├── /scripts
│   └── data_pull_kaneohe.qmd
│   └── data_pull_kawa.qmd
│   └── function.R
│   └── modeling.qmd
├── /outputs
│   └── hydrograph_kaneohe.png
│   └── hydrograph_kawa.png
│   └── test_kaneoheN.png
│   └── test_kaneoheP.png
│   └── test_kawaN.png
│   └── test_kawaP.png
└── README.md    
```
## How to reproduce work
1. Clone this git hub repository in RStudio
2. Load in libraries: tidyverse, here, strex, dataRetrieval (install if needed)
3. Install rloadest package in R, see https://github.com/USGS-R/rloadest for more info. 
4. Run data_pull_kawa.qmd
5. Run data_pull_kaneohe.qmd
6. Run modeling.qmd
