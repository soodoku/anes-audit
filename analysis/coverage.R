source("analysis/changes.R")
setDTthreads(2)
read_result <- function(name) fread(paste0("analysis/results/",name,".csv"))
paths <- c(ANES="ANES/studies/", GSS="GSS/studies/results/", Pew="Pew/studies/")
rows <- list()
add <- function(test, survey, unit, total, flagged) {
  stopifnot(total>0, flagged>=0, flagged<=total)
  rows[[length(rows)+1]] <<- data.table(test,survey,unit,total,flagged)
}
jumps <- list()
for (s in names(paths)) {
  path <- paths[[s]]
  inventory <- fread(paste0(path, if(s=="Pew") "roster.csv" else "coverage.csv"))
  add("Outside numeric profile",s,"field-years",sum(inventory$fields),
      sum(inventory$fields-inventory$profiled))
  if (s=="Pew") {
    x <- fread(paste0(path,"items.csv"))
    setorder(x,country,sex,item,year)
    stopifnot(!anyDuplicated(x,by=c("country","sex","item","year")))
    x[, prior_year:=shift(year),by=.(country,sex,item)]
    x[, prior:=shift(codes),by=.(country,sex,item)]
    measures <- melt(x, id.vars=c("country","sex","item","year","n","prior_year"),
                     measure.vars=c("favorable","unfavorable","missing"))
    measures[, c("base","before"):=shift(list(n,value)),by=.(country,sex,item,variable)]
    pairs <- measures[n>=200 & base>=200 & year-prior_year<=4]
    pairs[,delta:=100*(value-before)]
    flags <- pairs[abs(delta)>=10-1e-9]
    stopifnot(nrow(flags[country=="India" & year==2017 & sex==2 & item=="us" &
                          variable=="favorable" & delta < -12])==1)
    fwrite(flags,"analysis/results/pew_jumps.csv")
    add("At least 10 percentage points",s,"weighted share pairs",nrow(pairs),nrow(flags))
    x <- x[!is.na(prior_year)]
    add("Observed codes changed",s,"country-sex-item pairs",nrow(x),sum(x$codes!=x$prior))
    add("Same count, different codes",s,"country-sex-item pairs",nrow(x),
        sum(x$codes!=x$prior & lengths(strsplit(x$codes," "))==lengths(strsplit(x$prior," "))))
    next
  }
  sets <- fread(paste0(path,"sets.csv"))
  x <- sets[!is.na(prior_year)]
  add("Observed codes changed",s,"field pairs",nrow(x),sum(x$value_change))
  add("Same count, different codes",s,"field pairs",nrow(x),sum(x$value_change & x$observed==x$prior_observed))
  add("Dictionary codes changed",s,"field pairs",nrow(x),sum(x$dictionary_change))
  d <- fread(cmd=paste("gzip -dc",paste0(path,"frequencies.csv.gz")),
             drop="label", colClasses=c(code="character"),na.strings=NULL)
  if (s=="ANES") d <- merge(d,sets[,.(year,field,item)],by=c("year","field"))
  counts <- d[n>0,.(survey=s,item,year,code,n)]
  totals <- counts[,.(actual=sum(n)),by=.(year,item)]
  stopifnot(nrow(totals)==nrow(sets),all(totals[sets,on=.(year,item),actual==i.total]))
  z <- changes(counts,threshold=0)[n>0 | before>0]
  jumps[[s]] <- z[abs(delta)>=10-1e-9]
  add("At least 10 percentage points",s,"code pairs",nrow(z),nrow(jumps[[s]]))
}
out <- rbindlist(jumps)
stopifnot(nrow(out[survey=="GSS" & item=="sexfreq" & code==".i" & year==2012 & delta>10])==1)
fwrite(out,"analysis/results/annual_jumps.csv")
x <- read_result("source_checks")
add("Raw values differ","ANES","jointly observed cells",sum(x$compared),sum(x$different))
x <- fread("GSS/studies/results/source_checks.csv")[!is.na(different)]
add("Raw values differ","GSS","matched cells including missing",sum(x$matched),sum(x$different))
for (name in c("consistency","indexes")) {
  x <- read_result(name)
  add(name,"ANES","respondent comparisons",sum(x[[if(name=="indexes") "compared" else "tested"]]),sum(x$disagree))
}
x <- read_result("survey_tests")
x[,survey:=sub("-.*","",wave)]
for (s in names(paths)) for (m in unique(x[survey==s,metric])) {
  y <- x[survey==s & metric==m]
  add(paste("Interviewer",m),s,paste("IDs across",uniqueN(y$wave),"waves"),nrow(y),sum(y$p_max<.05))
}
result <- rbindlist(rows)
setorder(result,test,survey)
fwrite(result,"analysis/results/test_counts.csv")
print(result)
