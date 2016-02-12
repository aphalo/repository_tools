library(installr)
#Get currently installed packages
packages_df <- as.data.frame(installed.packages("C:/Program Files/R/R-3.2.3/library"))

package_list <- as.character(packages_df$Package)

chosen_package_list <- grep("photobiology", package_list, value = TRUE, ignore.case = TRUE)

#Re-install Install packages
install.packages(chosen_package_list)

remove.packages(chosen_package_list, .libPaths()[2] )

