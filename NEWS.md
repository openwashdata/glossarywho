# glossarywho 1.1.0

* The R data object `definitions`, the CSV file and the XLSX file hold the same 217 definitions. Before, the R data and the XLSX file had 207 rows and the CSV file had 218 (#5).
* 16 terms that were missing or cut short in the R data are added or completed, among them "Administrative area", "Compliance", "Geospatial data" and "Reliability of data". Rows that held only a part of an entry are joined with the entry they belong to (#5).
* Every definition is checked against the text of the WHO publication. Page letters, double spaces and parts of the next entry are removed (#5).
* The terms in `themes` are written as in `definitions`, so the two tables can be joined without a loss. Every definition has at least one thematic area (#5).
* README: a map of the glossary, one square per term, replaces the bar chart and the word cloud, in which the axis labels were swapped and the word sizes did not match the word counts. On the website a square opens the page of its term.
* CITATION.cff and inst/CITATION carry the Zenodo concept DOI and declare the work as a dataset; DESCRIPTION has keywords and the spatial and temporal coverage.

# glossarywho 1.0.1

* Release archived on Zenodo.

# glossarywho 1.0.0

* First release on GitHub.
