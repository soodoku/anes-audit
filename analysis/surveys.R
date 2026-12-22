library(data.table)
library(haven)
set.seed(12196)
source("analysis/audit_wave.R")
anes <- function(r) {
  yr <- r$year
  e <- new.env()
  a <- e[[load(sprintf("data/studies/timeseries_%s.rda",yr),e)[1]]]
  people <- readRDS(sprintf("data/people%s.rds",yr))
  key <- fread("analysis/results/source_roster.csv")[year==yr,key]
  j <- match(people$VCF0006,a[[key]])
  stopifnot(!anyNA(j),!anyDuplicated(j))
  a <- a[j,]
  t <- as.matrix(a[match(r$first,names(a)):match(r$last,names(a))])
  maximum <- if (yr<=1976) 97 else 100
  special <- if (yr<=1976) 98:99 else if (yr<=1996) 997:999 else
    if (yr==2004) c(777,888,889) else if (yr==2008) c(-6,-8,-9) else c(-99,-89,-88)
  stopifnot(all(is.na(t) | t %in% c(0:maximum,special)))
  t[t<0 | t>maximum] <- NA
  who <- a[[r$who]]
  if (is.character(who)) who[!grepl("^ANES",who)] <- NA else {
    who <- as.numeric(who)
    who[who<=0 | who>=999999999] <- NA
  }
  duration <- if (!nzchar(r$minutes)) rep(NA_real_,nrow(a)) else as.numeric(a[[r$minutes]])
  duration[duration<=0 | duration>=990] <- NA
  area <- as.numeric(a[[r$area]])
  area[area<=0] <- NA
  ed <- people$VCF0110
  ed <- ifelse(ed %in% 1:2,1,ifelse(ed %in% 3:4,2,0))
  use <- !is.na(who)
  audit_wave("ANES",yr,t[use,,drop=FALSE],who[use],area[use],people$VCF0104[use],ed[use],
             duration[use],rowMeans(t[use,,drop=FALSE],na.rm=TRUE))
}
gss <- function(yr) {
  root <- Sys.getenv("GSS_DIR","../stddev/data")
  path <- Sys.glob(sprintf("%s/gss%02d/*dta",root,yr%%100))
  stopifnot(length(path)==1)
  a <- read_dta(path)
  names(a) <- tolower(names(a))
  a <- a[which(a$form==1),]
  vars <- paste0("nat",c("envir","heal","educ","crime","drug","city","arms"),"_1")
  stopifnot(all(vapply(a[vars],function(v) !any(as.character(as_factor(v))=="IAP",na.rm=TRUE),TRUE)))
  t <- as.matrix(a[vars])
  stopifnot(all(is.na(t) | t %in% 1:3))
  colnames(t) <- sub("_1$","",colnames(t))
  audit_wave("GSS",yr,t,as.numeric(a$intid_1),as.numeric(a$region_1),as.numeric(a$sex_1),
             ifelse(is.na(a$educ_1),0,ifelse(a$educ_1<=12,1,2)),
             as.numeric(a$lngthinv_1),rowMeans(t==1,na.rm=TRUE))
}
pew <- function(r) {
  root <- Sys.getenv("PEW_DIR","../../in-rolls/pew-pakistan-nonresponse/data/raw")
  f <- Sys.glob(sprintf("%s/%s/*sav",root,r$year))
  stopifnot(length(f)==1)
  select <- c("COUNTRY",unlist(r[,-1]))
  a <- read_sav(f,encoding="latin1",user_na=TRUE,col_select=tidyselect::all_of(select[nzchar(select)]))
  a <- a[which(as.character(as_factor(a$COUNTRY))=="Pakistan"),]
  t <- as.matrix(a[unlist(r[,7:12])])
  stopifnot(all(t %in% c(1:4,8,9)))
  t[t>4] <- NA
  colnames(t) <- names(r)[7:12]
  getcol <- function(v) if (nzchar(v)) as.numeric(a[[v]]) else rep(NA_real_,nrow(a))
  ed <- getcol(r$educ)
  audit_wave("Pew",r$year,t[,1:5],getcol(r$who),getcol(r$area),getcol(r$sex),
             ifelse(is.na(ed) | ed>=97,0,ifelse(ed==1,1,2)),rep(NA_real_,nrow(a)),
             as.numeric(t[,3]>=3),getcol(r$weight),!is.na(t[,6]))
}
run_rows <- function(file,fn) {
  rows <- fread(file)
  lapply(seq_len(nrow(rows)),function(i) fn(rows[i]))
}
waves <- c(run_rows("analysis/pew.csv",pew),lapply(c(2006,2008,2010),gss),run_rows("analysis/batteries.csv",anes))
collect <- function(name) rbindlist(lapply(waves,"[[",name),fill=TRUE)
for (name in c("trend","categories","profiles","tests")) {
  fwrite(collect(name),paste0("analysis/results/survey_",name,".csv"))
}
