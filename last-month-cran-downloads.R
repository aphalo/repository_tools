library(cranlogs)
library(dplyr)

logs <- cran_downloads(c("ggpp", "ggpmisc", "gginnards", "ggspectra", 
                         "photobiology", "SunCalcMeeus", "photobiologyPlants",
                         "photobiologyLEDs", "photobiologyLamps",
                         "photobiologyFilters", "photobiologySun",
                         "photobiologySensors", "photobiologyInOut",
                         "photobiologyWavebands",
                         "learnrbook"), 
                       "last-month")
logs |>
  group_by(package) |>
  summarise(count = sum(count))

# cran_top_downloads("last-month", count = 20)
