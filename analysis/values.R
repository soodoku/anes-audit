library(haven)
library(data.table)
setDTthreads(2)
# Keep Stata missing tags distinct. Harmonization would obscure code changes.
encode <- function(x) {
  y <- as.character(as.numeric(x))
  tag <- na_tag(as.double(x))
  y[is.na(x)] <- "."
  y[!is.na(tag)] <- paste0(".", tag[!is.na(tag)])
  y
}
