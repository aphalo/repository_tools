library(tools)

setwd("L:/aphalo/Documents/photoCRAN-test/src/contrib")
write_PACKAGES(type="source", verbose = TRUE)

# setwd("L:/aphalo/Documents/photoCRAN/bin/windows/contrib/3.1")
# write_PACKAGES(type = "win.binary", verbose = TRUE)

setwd("L:/aphalo/Documents/photoCRAN-test/bin/windows/contrib/3.2")
write_PACKAGES(type = "win.binary", verbose = TRUE)

setwd("L:/aphalo/Documents/photoCRAN-test/bin/windows/contrib/3.3")
write_PACKAGES(type = "win.binary", verbose = TRUE)

# photobiology_packages <- c("photobiologyAll", "photobiologygg")
# 
# install.packages(photobiology_packages, repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))
# 
# update.packages(repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))
# 
# install.packages("lamps", repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"), type="source")
