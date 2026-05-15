#
# Location of R library, update once as needed
libpath <- .libPaths()[1] # the current R version
print(libpath)

#Get currently installed packages in old R version edit by hand using current as example
installed_packages_df <- as.data.frame(installed.packages(libpath <- .libPaths()[1]))

package_list_source <- as.character(installed_packages_df$Package)

save(package_list_source, file = "packages-4.5.rda")

# SWITCH TO R version where to install packages
#-----------------------------------------------

list.files(pattern = "^packages")

# load list from another installation
load("packages-4.5.rda")

#Get currently installed packages in new R version
installed_packages_df <- as.data.frame(installed.packages(libpath <- .libPaths()[1]))

installed_package_list <- as.character(installed_packages_df$Package)

# Check what packages are missing
missing_package_list <- setdiff(package_list_source, installed_package_list)

# If you want to subset packages with a certain string in their name
# chosen_package_list <- grep("photobiology", package_list, value = TRUE, ignore.case = TRUE)

# Install packages
install.packages(missing_package_list)

## Done!

# To uninstall (if needed)
# remove.packages(chosen_package_list, .libPaths()[1] )

#Re-install User-Installed packages
install.packages(package_list)

# remove.packages(package_list, .libPaths()[2] )
