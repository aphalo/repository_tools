
dependencies_with_maintainers <-
  function(packages, which = c("Depends", "Imports", "Suggests", "LinkingTo"),
           recursive = FALSE, reverse = TRUE) {
    contrib.url(getOption("repos")["CRAN"], "source")
    ## trigger chooseCRANmirror() if required, so it's usable here:
    description <- sprintf("%s/web/packages/packages.rds",
                           getOption("repos")["CRAN"])
    if(substring(description, 1L, 7L) == "file://")
      con <- file(description, "rb")
    else
      con <- url(description, "rb")
    on.exit(close(con))
    db <- readRDS(gzcon(con))
    rownames(db) <- NULL
    
    rdepends <- tools::package_dependencies(packages, db, which,
                                            recursive = recursive,
                                            reverse = reverse)
    rdepends <- sort(unique(unlist(rdepends)))
    pos <- match(rdepends, db[, "Package"], nomatch = 0L)
    
    print(db[pos, c("Package", "Version", "Maintainer")])
  }

dependencies_with_maintainers("photobiology")
dependencies_with_maintainers("photobiologyWavebands")
dependencies_with_maintainers("photobiologyInOut")
dependencies_with_maintainers("photobiologyLamps")
dependencies_with_maintainers("photobiologyLEDs")
dependencies_with_maintainers("photobiologyPlants")
dependencies_with_maintainers("ggspectra")
dependencies_with_maintainers("ggpmisc")
dependencies_with_maintainers("ggpp")
dependencies_with_maintainers("gginnards")

dependencies_with_maintainers("photobiology", reverse = FALSE)
dependencies_with_maintainers("photobiologyWavebands", reverse = FALSE)
dependencies_with_maintainers("photobiologyInOut", reverse = FALSE)
dependencies_with_maintainers("photobiologyLamps", reverse = FALSE)
dependencies_with_maintainers("photobiologyLEDs", reverse = FALSE)
dependencies_with_maintainers("photobiologyPlants", reverse = FALSE)
dependencies_with_maintainers("ggspectra", reverse = FALSE)
dependencies_with_maintainers("ggpmisc", reverse = FALSE)
dependencies_with_maintainers("ggpp", reverse = FALSE)
dependencies_with_maintainers("gginnards", reverse = FALSE)
