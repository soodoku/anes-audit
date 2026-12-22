source("analysis/cdf.R")
library(haven)
dir.create("analysis/results", showWarnings = FALSE)
save_table <- function(d, name) write.csv(d, paste0("analysis/results/", name, ".csv"), row.names = FALSE)
x <- read_dta(cdf_bytes())
stopifnot(unique(x$Version) == "ANES_CDF_VERSION:2026-Feb-5")
x[] <- lapply(x, zap_labels)
y <- x$VCF0004
id <- x$VCF0006
stopifnot(!anyNA(id), !anyDuplicated(data.frame(y,id)),
          setequal(y, c(1948, seq(1952,2004,2), seq(2008,2024,4))))
years <- split(seq_along(y), y)
coverage <- do.call(rbind, lapply(years, function(i) {
  a <- x[i,]
  data.frame(year=y[i[1]], variable=names(a), cases=length(i),
             present=colSums(!is.na(a)), levels=sapply(a,function(v) length(unique(v[!is.na(v)]))))
}))
save_table(coverage,"coverage")
for (v in c("VCF0140a","VCF0731","VCF0648","VCF0609","VCF0613"))
  save_table(as.data.frame.matrix(table(y,x[[v]],useNA="ifany")) |>
               cbind(year=names(years)),v)
print(table(x$VCF0731))
print(table(x$VCF0140,x$VCF0140a))
getv <- function(v) x[[paste0("VCF",v)]]
check <- function(v, inputs, pred, maximum) {
  obs <- getv(v)
  ok <- obs %in% 0:maximum
  can <- !is.na(pred)
  bad <- ok & can & obs != pred
  tab <- aggregate(cbind(scored=ok, computable=can, compared=can & ok,
                         disagree=bad, unscored=can & !ok, unsupported=ok & !can),
                   list(year=y),sum)
  tab$index <- v
  ii <- bad | (can != ok)
  save_table(data.frame(year=y,id,x[paste0("VCF",inputs)],pred,obs)[ii,],v)
  tab
}
score <- function(v, points) points[match(getv(v),seq_along(points))]
avg <- function(...) {
  a <- rowMeans(cbind(...),na.rm=TRUE)
  floor(a+0.5)
}
eff <- c(0,100,50)
lin <- c(0,50,100)
a <- score("0609",eff)
b <- score("0613",eff)
checks <- list(check("0648",c("0609","0613"),avg(a,b),100),
               check("0649",c("0622","0624"),avg(score("0622",lin),score("0624",lin)),100),
               check("0656",c("0604","0605","0606","0608"),
                     avg(score("0604",c(0,33,67,100)),score("0605",c(0,100)),
                         score("0606",lin),score("0608",lin)),100))
for (s in list(c("0218","0224","0290","0291"),c("0424","0426","0412","0413"),
               c("0425","0427","0414","0415"))) {
  p <- getv(s[1])
  q <- getv(s[2])
  p[!p %in% 0:97] <- NA
  q[!q %in% 0:97] <- NA
  checks <- c(checks,list(check(s[3],s[1:2],ceiling((p+q)/2),97),
                          check(s[4],s[1:2],ceiling((p-q+100)/2),100)))
}
out <- do.call(rbind,checks)
save_table(out,"indexes")
print(subset(out,disagree+unscored+unsupported>0))
stats <- do.call(rbind,lapply(years,function(i) {
  z <- x$VCF0648[i]
  z[!z %in% 0:100] <- NA
  both <- complete.cases(a[i],b[i])
  data.frame(year=y[i[1]],published=sum(!is.na(z)),both=sum(both),
             only_say=sum(is.na(a[i]) & !is.na(b[i])),only_care=sum(!is.na(a[i]) & is.na(b[i])),
             mean=mean(z,na.rm=TRUE),paired=mean((a[i]+b[i])/2,na.rm=TRUE),
             rebuilt=mean(avg(a[i],b[i]),na.rm=TRUE))
}))
save_table(stats,"efficacy")
print(tail(stats,11))
raw <- read_dta("data/anes2004TS.dta")
i <- match(raw$V040001,id[y==2004])
stopifnot(length(i)==1212, !anyNA(i),!anyDuplicated(i))
edu <- x$VCF0140a[y==2004][i]
talk <- x$VCF0731[y==2004][i]
stopifnot(all(edu==c(1,1,2,3,5,5,6,7)[raw$V043254+1]),
          all(talk==ifelse(is.na(raw$V045153),9,raw$V045153)))
save_table(data.frame(id=raw$V040001, V043254=raw$V043254,edu,V045153=raw$V045153,talk),"source2004")
save_table(data.frame(year=y,id,six=x$VCF0140,seven=x$VCF0140a)[which(
  x$VCF0140!=ifelse(x$VCF0140a==7,6,x$VCF0140a)),],"education_conflicts")
effects <- list()
for (s in list(c("0424","0426","0413"),c("0425","0427","0415"))) {
  for (yr in c(2004,2008,2012)) {
    i <- y==yr
    z <- getv(s[3])[i]
    valid <- getv(s[1])[i] %in% 0:97 & getv(s[2])[i] %in% 0:97
    for (g in 0:2) {
      k <- z %in% 2:99 & (g==0 | x$VCF0104[i]==g)
      k[is.na(k)] <- FALSE
      w <- x$VCF0009x[i]
      for (weighted in c(FALSE,TRUE)) {
        wt <- if (weighted) w else rep(1,length(z))
        calc <- function(v,j) weighted.mean(v[j],wt[j])
        effects[[length(effects)+1]] <- data.frame(year=yr,index=s[3],gender=g,weighted,
          n=sum(k),pairs=sum(k & valid),published=calc(z,k),paired=calc(z,k & valid),
          above50=calc(z>50,k),paired_above50=calc(z>50,k & valid))
      }
    }
  }
}
save_table(do.call(rbind,effects),"impact")
trust <- cbind(score("0604",c(0,33,67,100)),score("0605",c(0,100)),
               score("0606",lin),score("0608",lin))
codes <- as.matrix(x[c("VCF0604","VCF0605","VCF0606","VCF0608")])
trust[which(codes==9)] <- 0
alt <- floor(rowMeans(trust,na.rm=TRUE)+0.5)
print(table(alt[y==2008]-x$VCF0656[y==2008],useNA="always"))
for (v in c("0291","0413","0415")) print(table(y[getv(v) %in% 0:1]))
for (s in list(c("0218","0224","0290","0291"),c("0424","0426","0412","0413"),
               c("0425","0427","0414","0415"))) {
  i <- y==2020 & getv(s[1]) %in% 0:97 & getv(s[2]) %in% 0:97
  u <- getv(s[1])[i]
  v <- getv(s[2])[i]
  stopifnot(all(getv(s[3])[i]==round((u+v)/2)),
            all(getv(s[4])[i]==round((u-v+100)/2)))
}
stopifnot(all(alt[y==2008 & x$VCF0656<=100]==x$VCF0656[y==2008 & x$VCF0656<=100]))
