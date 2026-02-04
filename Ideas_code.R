library(tidyverse)
library(janitor)
library(lubridate)
#dSDsd

# 1. Delayed Discharge (Bed Days Lost)
# 2. Emergency Admissions (Proxy for Frailty/Demand)
# 3. Social Care Capacity (if available)

delayed_days_raw <- read_csv("data/sparra_aggregated.csv")
%>% clean_names()
