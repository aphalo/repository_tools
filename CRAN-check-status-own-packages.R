# tools::CRAN_check_results()

my_packages <- c("photobiology", "photobiologyWavebands", "ggspectra",
                 "ggpmisc", "ggpp", "gginnards", 
                 "photobiologyFilters", "photobiologyLamps",
                 "photobiologyLEDs", "photobiologyInOut", "photobiologySensors",
                 "photobiologySun", "photobiologyPlants", "learnrbook")
tools::summarize_CRAN_check_status(my_packages)

