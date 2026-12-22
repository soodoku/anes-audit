source("analysis/cdf.R")
library(haven)
library(data.table)
book <- readLines("data/book",warn=FALSE)
start <- grep("^ ?VCF[0-9]{4}[a-zA-Z]? +",book)
keys <- sub("^ ?(VCF[0-9]{4}[a-zA-Z]?).*","\\1",book[start])
refs <- rbindlist(lapply(seq_along(keys),function(i) {
  b <- trimws(book[start[i]:c(start[-1]-1,length(book))[i]])
  s <- grep("^Sources +",b)
  if (!length(s)) return(NULL)
  lines <- sub("^Sources +","",b[s[1]:length(b)])
  lines <- grep("^(19|20)[0-9]{2}: +",lines,value=TRUE)
  if (!length(lines)) return(NULL)
  data.table(variable=keys[i],year=as.integer(substr(lines,1,4)),source=trimws(sub("^.*?: +","",lines)))
}))
cdf <- as.data.table(read_dta(cdf_bytes()))
cdf <- cdf[,lapply(.SD,zap_labels)]
stopifnot(!anyNA(cdf$VCF0006), !anyDuplicated(cdf,by=c("VCF0004","VCF0006")))
early <- read_dta(Sys.glob("../stddev/data/anes/anes5660/*dta"))
load_study <- function(year) {
  if (year %in% c(1956,1958,1960)) return(early)
  if (year==2024) return(fread("data/studies/2024.csv",na.strings=c("","NA")))
  file <- sprintf("data/studies/timeseries_%s.rda",year)
  if (!file.exists(file)) return(NULL)
  e <- new.env()
  e[[load(file,e)[1]]]
}
score <- function(z) c(0,0,50,100,100)[match(z,1:5)]
timing <- function(d,a) {
  pre <- score(a$V960568)
  post <- score(a$V961245)
  care <- score(a$V961244)
  mixed <- rowMeans(cbind(care,pre),na.rm=TRUE)
  released <- d$VCF0648
  released[released==999] <- NA
  stopifnot(isTRUE(all.equal(mixed,released,check.attributes=FALSE)))
  both <- complete.cases(care,pre,post)
  two <- (care+post)/2
  out <- data.table(id=d$VCF0006,care,pre,post,released,two,both)
  fwrite(out,"data/timing.csv")
  print(out[both==TRUE,.(n=.N,mixed=mean(released),post=mean(two),
                         changed=sum(released!=two),higher=sum(two>released),lower=sum(two<released))])
  fwrite(out[both==TRUE,.N,by=.(pre,post)][order(pre,post)],"analysis/results/timing.csv")
  fwrite(data.table(sample=c("published","two_post","complete_mixed","complete_post"),
                    n=c(sum(!is.na(released)),sum(!is.na(two)),rep(sum(both),2)),
                    mean=c(mean(released,na.rm=TRUE),mean(two,na.rm=TRUE),
                           mean(released[both]),mean(two[both]))),"analysis/results/timing_means.csv")
}
study <- function(yr) {
  d <- cdf[VCF0004==yr]
  a <- load_study(yr)
  kind <- if (is.null(a)) "unavailable" else if (yr<1968) "panel" else if (yr==2024) "CSV" else "anesr"
  key <- refs[year==yr & variable=="VCF0006",source][1]
  if (yr==1958) key <- "V580300"
  if (yr==1960) key <- "V600568"
  key <- sub("\\(.*","",key)
  if (!is.null(a) && !key %in% names(a)) stop(paste(yr,key))
  if (is.null(a)) return(list(roster=data.table(year=yr,kind,key,n=nrow(d))))
  names(a) <- tolower(names(a))
  ids <- as.numeric(a[[tolower(key)]])
  use <- which(ids>0)
  if (anyDuplicated(ids[use])) stop(paste(yr,"duplicate"))
  j <- use[match(d$VCF0006,ids[use])]
  r <- data.table(year=yr,kind,key,n=nrow(d),raw=nrow(a),positive_ids=length(use),
                  matched=sum(!is.na(j)),cdf_only=sum(is.na(j)),source_only=sum(!ids[use] %in% d$VCF0006))
  print(r)
  available <- !is.na(j)
  a <- as.data.frame(a)[j[available],,drop=FALSE]
  d <- d[available]
  if (yr %in% fread("analysis/batteries.csv")$year) {
    saveRDS(d[,.(VCF0006,VCF0104,VCF0110)],sprintf("data/people%s.rds",yr))
  }
  if (yr==1996) {
    names(a) <- toupper(names(a))
    timing(d,a)
    names(a) <- tolower(names(a))
  }
  cross <- refs[year==yr]
  if (yr<1968) {
    cross <- data.table(year=yr,variable=c("VCF0006","VCF0104","VCF0101"),
       source=c(key,c("V560171","V580468","V600684")[match(yr,c(1956,1958,1960))],
                c("V560295","V580472","V600688")[match(yr,c(1956,1958,1960))]))
  }
  checks <- rbindlist(lapply(seq_len(nrow(cross)),function(i) {
    name <- cross$variable[i]
    from <- tolower(cross$source[i])
    if (yr==1970) from <- sub("\\(type 0\\)","",from)
    v <- d[[name]]
    u <- a[[from]]
    if (!is.numeric(v) || !is.numeric(u)) return(NULL)
    u <- as.numeric(u)
    keep <- !is.na(u) & !is.na(v)
    data.table(year=yr,variable=name,source=from,matched=nrow(d),compared=sum(keep),
               different=sum(u[keep]!=v[keep]),only_source=sum(!is.na(u)&is.na(v)),
               only_cdf=sum(is.na(u)&!is.na(v)),both_blank=sum(is.na(u)&is.na(v)))
  }))
  if (yr==2024) {
    bad <- which(rowSums(as.matrix(d[,.(VCF9201,VCF9202,VCF9207,VCF9208)])>10,na.rm=TRUE)>0)
    raw <- as.matrix(a[bad,paste0("v24243",2:5)])
    stopifnot(length(bad)==5,all(raw==as.matrix(d[bad,.(VCF9201,VCF9202,VCF9207,VCF9208)])),
              all((a$v241379==2)==(d$VCF0878 %in% 2)))
    fwrite(data.table(id=d$VCF0006[bad],raw),"analysis/results/rating_sources.csv")
    print(table(a$v241379,d$VCF0878,useNA="always"))
    fwrite(as.data.table(table(source=a$v241379,cdf=d$VCF0878,useNA="always")),"analysis/results/adoption_source.csv")
  }
  pair <- fread("analysis/candidates.csv")[year==yr]
  therm <- NULL
  if (nrow(pair)) {
    stopifnot(all(tolower(c(pair$dem,pair$rep)) %in% names(a)))
    dem <- as.numeric(a[[tolower(pair$dem)]])
    repub <- as.numeric(a[[tolower(pair$rep)]])
    valid <- if (yr<=1976) 0:97 else 0:100
    both <- dem %in% valid & repub %in% valid &
            d$VCF0424 %in% 0:97 & d$VCF0426 %in% 0:97
    therm <- data.table(year=yr,dem=pair$dem,rep=pair$rep,
      cited_dem=refs[year==yr & variable=="VCF0424",source][1],
      compared=sum(both),dem_matches=sum(d$VCF0424[both]==pmin(dem[both],97)),
      rep_matches=sum(d$VCF0426[both]==pmin(repub[both],97)),
      dem_matches_rep=sum(d$VCF0424[both]==pmin(repub[both],97)))
  }
  list(roster=r,checks=checks,therm=therm)
}
out <- lapply(sort(unique(cdf$VCF0004)),study)
for (k in c("roster","checks","therm")) fwrite(rbindlist(lapply(out,"[[",k),fill=TRUE),paste0("analysis/results/source_",k,".csv"))
fwrite(refs,"analysis/results/source_references.csv")
