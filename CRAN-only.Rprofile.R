message(ifelse(length(.libPaths()) > 1,
               "Using libraries at paths:\n",
               "Using library at path:\n"),
        paste("-", .libPaths(), collapse = "\n"), sep = "")

# warn on partial matches
# options(warnPartialMatchAttr = TRUE,
#         warnPartialMatchDollar = TRUE,
#         warnPartialMatchArgs = TRUE,
#         Ncpus = parallel::detectCores())

if (!grepl("unstable", version$status)) {
  options(repos = list(CRAN = "https://cran.rstudio.com/"))
} else {
  options(repos = list(CRAN = "https://cran.rstudio.com/"))
}
# options(max.print = 10)
