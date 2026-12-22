read_result <- function(name) {
  folder <- if (startsWith(name, "media2012/")) "analysis/" else "analysis/results/"
  read.csv(paste0(folder, name, ".csv"), check.names = FALSE, stringsAsFactors = FALSE)
}
