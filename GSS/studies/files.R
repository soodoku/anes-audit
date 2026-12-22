source("analysis/values.R")
annual <- function(year) {
  z <- sprintf("data/gss/%d.zip",year)
  member <- subset(unzip(z,list=TRUE),grepl("[.]dta$",Name,ignore.case=TRUE))
  stopifnot(nrow(member)==1)
  con <- unz(z,member$Name,"rb")
  on.exit(close(con))
  a <- read_dta(readBin(con,"raw",member$Length))
  names(a) <- tolower(names(a))
  stopifnot(all(a$year==year),!anyDuplicated(names(a)),!anyDuplicated(a$id))
  a
}
