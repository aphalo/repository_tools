# Install same packages as in another installation 
# Location of R library, update once as needed
libpath <- .libPaths()[1] # the current R version

print(libpath)

#Get currently installed packages in old R version edit by hand using current as example
# It will look different for other OSs
packages_df <- as.data.frame(installed.packages(.libPaths()[1]))

package_list <- as.character(packages_df$Package)

# to synchronize with another computer
save(packages_df, package_list, file = "packages-4.4.rda")

# HERE close and reopen in another R installation or computer
# making the .rda file saved here available

# to synchronize with another computer
load("packages-4.4.rda")

#Get currently installed packages in new R version
installed_packages_df <- as.data.frame(installed.packages(libpath <- .libPaths()[1]))

installed_package_list <- as.character(installed_packages_df$Package)

# Check what pacakges are missing
missing_package_list <- setdiff(package_list, installed_package_list)

# If you want to subset packages with a certain string in their name
# chosen_package_list <- grep("photobiology", package_list, value = TRUE, ignore.case = TRUE)

# Install packages
install.packages(missing_package_list)

## Done!

