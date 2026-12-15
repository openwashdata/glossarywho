definitions_path <- "inst/extdata/definitions.csv"
definitions <- readr::read_csv(definitions_path)
output_dir <- "vignettes/articles/"

for (i in 1:nrow(definitions)) {
  term <- definitions$Term[i]
  desc <- definitions$Description[i]

  content <- glue::glue(
    "---
title: \"{term}\"
output: rmarkdown::html_document
---

# {term}

{desc}
"
  )

  # A slash cannot be part of a file name
  file_name <- gsub("/", " or ", term, fixed = TRUE)
  writeLines(content, file.path(output_dir, paste0(file_name, ".Rmd")))
}
