library(data.table)
library(haven)
root <- Sys.getenv("GSS_DIR","../stddev/data")
a <- read_dta(Sys.glob(file.path(root,"gss08/*dta")))
common <- paste0(c("polviews","partyid","happy","relig","class","satfin","finrela","attend"),"_1")
standard <- paste0("nat",c("envir","heal","educ","crime","drug","city","arms"),"_1")
alternate <- paste0("nat",c("enviy","healy","educy","crimy","drugy","cityy","armsy"),"_1")
check <- function(form_id,items,name) {
  x <- a[which(a$form==form_id),]
  routed <- Reduce("|",lapply(x[items],function(z) as.character(as_factor(z)) %in% "IAP"))
  stopifnot(!any(routed & x$intid_1==57))
  x <- x[!routed,]
  d <- data.table(who=as.numeric(x$intid_1),region=as.numeric(x$region_1),sex=as.numeric(x$sex_1),
                  low=as.numeric(x$educ_1)<=12,minutes=as.numeric(x$lngthinv_1),
                  miss=rowMeans(is.na(as.matrix(x[items]))))
  d[,c("others","other_minutes"):=list(mean(miss[who!=57]),mean(minutes[who!=57],na.rm=TRUE)),
    by=.(region,sex,low)]
  d[who==57,.(form=form_id,items=name,n=.N,shared=sum(is.finite(others)),skips=sum(miss)*length(items),
              opportunities=.N*length(items),missing=mean(miss),local=mean(others,na.rm=TRUE),
              duration=mean(minutes),local_duration=mean(other_minutes,na.rm=TRUE))]
}
checks <- rbind(check(1,standard,"spending"),check(2,alternate,"spending"),
                check(1,common,"other"),check(2,common,"other"))
print(checks)
fwrite(checks,"analysis/results/gss_followup.csv")
p <- fread("analysis/pew.csv")[year==2010]
pew <- Sys.getenv("PEW_DIR","../../in-rolls/pew-pakistan-nonresponse/data/raw")
z <- read_sav(Sys.glob(file.path(pew,"2010/*sav")),encoding="latin1",user_na=TRUE)
z <- z[which(as.character(as_factor(z$COUNTRY))=="Pakistan"),]
t <- as.matrix(z[unlist(p[,7:11])])
d <- data.table(who=as.numeric(z$Q141),area=as.numeric(z$Q142PAK),sex=as.numeric(z$Q120),
                language=as.numeric(z$Q146PAK),education=as.numeric(z$Q129PAK),
                all_missing=rowSums(t>4)==5,miss=rowMeans(t>4),sharif=z$Q35A %in% 1:4)
out <- d[,.(n=.N,women=sum(sex==2),no_school=sum(education==1),areas=uniqueN(area),
            languages=uniqueN(language),missing=mean(miss),empty=sum(all_missing),
            answered_reference=sum(sharif),selective=sum(all_missing & sharif)),by=who]
print(out[who %in% c(14,26)])
fwrite(out,"analysis/results/pew_followup.csv")
# Preserve the original search over interviewers when tightening the comparison.
source("analysis/audit_wave.R")
set.seed(2010146)
t[t>4] <- NA
strict <- audit_wave("PewLanguage",2010,t,d$who,interaction(d$area,d$language),d$sex,
                     ifelse(is.na(d$education) | d$education>=97,0,ifelse(d$education==1,1,2)),
                     rep(NA_real_,nrow(d)),as.numeric(t[,3]>=3),reference=d$sharif)
fwrite(strict$tests[metric=="selective"],"analysis/results/pew_language.csv")
