# 1. Install & Load
if (!require("phsopendata")) install.packages("phsopendata")
library(phsopendata)
library(tidyverse)
library(janitor)

#https://www.opendata.nhs.scot/dataset/delayed-discharges-in-nhsscotland

# 2. Function to fetch the latest available data
# Use the 'dataset name' (slug) from the PHS Open Data portal
get_phs_data <- function(slug) {
  get_latest_resource(dataset_name = slug) %>%
    clean_names()
}

# 3. Pulling the 'Elderly Care' Essentials (Data up to 2025/26)
# Bed days lost to delayed discharge
delayed_discharges <- get_dataset("delayed-discharges-in-nhsscotland",row_filters = list(MonthOfDelay=202512))

# Emergency admissions (the 'Demand' side)
hospital_activity <- get_dataset("inpatient-and-daycase-activity")

# Care Home capacity (the 'Supply' side solution)
care_home_data <- get_phs_data("care-home-census")