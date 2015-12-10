#Get currently installed packages
package_df <- as.data.frame(installed.packages("C:/Program Files/R/R-3.2.2/library"))
package_list <- as.character(package_df$Package)

#Re-install Install packages
install.packages(package_list)
