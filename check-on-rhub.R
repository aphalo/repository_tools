setwd("D:/aphalo/Documents/Rpackages")
pkg.files <- list.files(pattern = "*.tar.gz", full.names = TRUE)
if (length(pkg.files) > 1) {
  print(pkg.files)
  n <- readline("Which file to test? ")
  n <- as.integer(n)
} else {
  n <- 1L
}
print(pkg.files[n])
if (tolower(readline("Confirm: y/-")) == "y" ) {
  rhub::check_for_cran(path = pkg.files[n])
}

