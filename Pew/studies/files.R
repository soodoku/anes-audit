library(haven)
library(data.table)
setDTthreads(2)
root <- Sys.getenv("PEW_DIR","../../in-rolls/pew-pakistan-nonresponse/data/raw")
file_for <- function(y) {
  f <- Sys.glob(file.path(root,y,"*.sav"))
  stopifnot(length(f)==1)
  f
}
pew <- function(y,...) read_sav(file_for(y),encoding=if(y==2009) "latin1" else NULL,user_na=TRUE,...)
