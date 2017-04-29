library(tools)

setwd("D:/aphalo/Documents/r4p-CRAN/src/contrib")
write_PACKAGES(type="source", verbose = TRUE)

setwd("D:/aphalo/Documents/r4p-CRAN/bin/windows/contrib/3.3")
write_PACKAGES(type = "win.binary", verbose = TRUE)

setwd("D:/aphalo/Documents/r4p-CRAN/bin/windows/contrib/3.4")
write_PACKAGES(type = "win.binary", verbose = TRUE)

