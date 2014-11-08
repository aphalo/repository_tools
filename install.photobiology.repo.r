library(tools)

setwd("Z:/R/src/contrib")
write_PACKAGES(type="source")

# setwd("Z:/R/bin/windows/contrib/3.0")
# write_PACKAGES()

setwd("Z:/R/bin/windows/contrib/3.1")
write_PACKAGES()

photobiology_packages <- c("photobiology", "photobiologyVIS", "photobiologyUV", 
                           "photobiologyCry", "photobiologyPhy", 
                           "photobiologyLamps", "photobiologyLEDs", "photobiologySun", 
                           "photobiologygg", "photobiologyFilters",  "photobiologySensors")

install.packages(photobiology_packages, repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))

install.packages("photobiologyAll", repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))

update.packages(lib.loc = .libPaths()[1], repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))

install.packages("lamps", repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"), type="source")

update.packages(lib.loc = .libPaths()[1], repos = "http://www.mv.helsinki.fi/aphalo/R")

setRepositories(graphics = getOption("menu.graphics"),
                ind = NULL, addURLs = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R"))

setRepositories(graphics = getOption("menu.graphics"),
                ind = c(1, 6), addURLs = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R"))

setRepositories()

update.packages(checkBuilt=TRUE)

