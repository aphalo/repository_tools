message(ifelse(length(.libPaths()) > 1,
               "Using libraries at paths:\n",
               "Using library at path:\n"),
        paste("-", .libPaths(), collapse = "\n"), sep = "")

# warn on partial matches
# options(warnPartialMatchAttr = TRUE,
#         warnPartialMatchDollar = TRUE,
#         warnPartialMatchArgs = TRUE,
#         Ncpus = parallel::detectCores())

if (version$major == "4" && grepl("^6", version$minor)) {
  options(repos = list(CRAN = "https://cran.rstudio.com/",
                       bioconductor = "https://bioconductor.org/packages/3.23/bioc",
#                      tidyverse.univ = "https://tidyverse.r-universe.dev",
#                      slowkow.univ = "https://slowkow.r-universe.dev",
                       aphalo.univ = "https://aphalo.r-universe.dev"))
} else if (version$major == "4" && grepl("^5", version$minor)) {
  options(repos = list(CRAN = "https://cran.rstudio.com/",
                       bioconductor = "https://bioconductor.org/packages/3.22/bioc",
                       #                      tidyverse.univ = "https://tidyverse.r-universe.dev",
                       #                      slowkow.univ = "https://slowkow.r-universe.dev",
                       aphalo.univ = "https://aphalo.r-universe.dev"))
} else {
  options(repos = list(CRAN = "https://cran.rstudio.com/",
                       r4photobiology = "https://aphalo.r-universe.dev"))
}
options(max.print = 150)
