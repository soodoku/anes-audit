library(haven)
root <- Sys.getenv("GSS_DIR","../stddev/data")
rows <- lapply(c(2006,2008,2010),function(cohort) {
  path <- Sys.glob(sprintf("%s/gss%02d/*dta",root,cohort%%100))
  stopifnot(length(path)==1)
  a <- read_dta(path,col_select=c(intyrs_1,intyrs_2,intyrs_3))
  do.call(rbind,lapply(1:3,function(wave) {
    v <- as.numeric(a[[wave]])
    data.frame(cohort,wave,year=cohort+2*(wave-1),valid=sum(!is.na(v)),
               at_191_days=sum(abs(v-191/365)<1e-7,na.rm=TRUE),max_years=max(v,na.rm=TRUE))
  }))
})
write.csv(do.call(rbind,rows),"GSS/002-interviewer-tenure/panels.csv",row.names=FALSE)
