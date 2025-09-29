# Read raw CSV
mm <- read.csv("data-raw/maternal_mortality.csv", stringsAsFactors = FALSE)

# Assign to final dataset name
maternal_mortality <- mm

# Save into data/maternal_mortality.rda
usethis::use_data(maternal_mortality, overwrite = TRUE)
