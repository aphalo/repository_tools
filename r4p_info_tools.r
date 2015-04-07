library(tools)

setwd("//p3plcpnl0151.prod.phx3.secureserver.net@SSL@2078/DavWWWRoot/public_html/R/src/contrib")
write_PACKAGES(type="source", verbose = TRUE)

setwd("//p3plcpnl0151.prod.phx3.secureserver.net@SSL@2078/DavWWWRoot/public_html/R/bin/windows/contrib/3.1")
write_PACKAGES(type = "win.binary", verbose = TRUE)

photobiology_packages <- c("photobiologyAll", "photobiologygg")

install.packages(photobiology_packages, repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))

update.packages(repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"))

install.packages("lamps", repos = c(photoCRAN = "http://www.mv.helsinki.fi/aphalo/R", CRAN = "http://cran.rstudio.com"), type="source")
