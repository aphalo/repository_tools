library(installr)
#Get currently installed packages
packages_df <- as.data.frame(installed.packages("C:/Users/aphalo/Documents/R/win-library/3.2"))

package_list <- as.character(packages_df$Package)

chosen_package_list <- grep("photobiology", package_list, value = TRUE, ignore.case = TRUE)

#Re-install Install packages
install.packages(chosen_package_list)

remove.packages(chosen_package_list, .libPaths()[2] )

#Re-install User-Installed packages
install.packages(package_list)

# remove.packages(package_list, .libPaths()[2] )
