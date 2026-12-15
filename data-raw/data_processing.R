# Description ------------------------------------------------------------------
# R script to process uploaded raw data into a tidy, analysis-ready data frame
# Load packages ----------------------------------------------------------------
## Run the following code in console if you don't have the packages
## install.packages(c("usethis", "fs", "here", "readr", "readxl", "openxlsx"))
library(usethis)
library(fs)
library(here)
library(readr)
library(readxl)
library(openxlsx)

# Read data --------------------------------------------------------------------
themes <- readr::read_csv(here::here("data-raw", "tidy_data_themes.csv"))

# definitions.xlsx is the first extraction from the PDF. It has entries that were
# cut or joined at line breaks. definitions_corrected.csv is the corrected table,
# with every entry checked against the text of data-raw/9789240105485-eng.pdf.
definitions <- readr::read_csv(here::here("data-raw", "definitions_corrected.csv"))

# Clean themes -----------------------------------------------------------------
# Remove line breaks inside terms and the underscores left by the extraction
themes$Term <- trimws(gsub("_$", "", gsub("\\s+", " ", themes$Term)))
themes$`Thematic Area` <- sub("source,collection", "source, collection",
                              themes$`Thematic Area`, fixed = TRUE)

# Write the terms as in definitions, so that the two tables can be joined
term_names <- c(
  "Age groupings recommended" = "Age groupings",
  "Age specific mortality rate" = "Age-specific mortality rate",
  "Chi-square (_2 ) test" = "Chi-square (\u03c72) test",
  "Disability adjusted life years" = "Disability adjusted life years (DALYs)",
  "Estimation methods" = "Estimation method",
  "Geographic information system" = "Geographic information systems",
  "International Classification of Diseases" =
    "International Classification of Diseases (ICD)",
  "Kappa statistic" = "Kappa statistic (K)",
  "Medical Certificate Cause of Death" = "Medical certification of cause of death",
  "Monitoring and evaluation Framework" =
    "Monitoring and evaluation (M&E) framework",
  "National representative" = "Nationally representative",
  "Positive Predictive Value" = "Positive predictive value",
  "Prevalence Rate" = "Prevalence rate",
  "Sustainable Development Goals" = "Sustainable Development Goals (SDGs)",
  "Understandable/simplicity" = "Understandable/Simplicity",
  "Usefulness/utility" = "Usefulness/Utility"
)
renamed <- themes$Term %in% names(term_names)
themes$Term[renamed] <- unname(term_names[themes$Term[renamed]])
stopifnot(
  all(themes$Term %in% definitions$Term),
  !anyDuplicated(definitions$Term)
)

# Export Data ------------------------------------------------------------------
usethis::use_data(themes, definitions, overwrite = TRUE)
fs::dir_create(here::here("inst", "extdata"))
readr::write_csv(themes,
                 here::here("inst", "extdata", paste0("themes", ".csv")))
openxlsx::write.xlsx(themes,
                     here::here("inst", "extdata", paste0("themes", ".xlsx")))
readr::write_csv(definitions,
                 here::here("inst", "extdata", paste0("definitions", ".csv")))
openxlsx::write.xlsx(definitions,
                 here::here("inst", "extdata", paste0("definitions", ".xlsx")))


