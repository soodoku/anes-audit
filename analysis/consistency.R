source("analysis/cdf.R")
library(haven)
if (!exists("x")) x <- read_dta(cdf_bytes())
x[] <- lapply(x,zap_labels)
y <- x$VCF0004
compare <- function(target, inputs, expected, eligible=rep(TRUE,length(y))) {
  obs <- x[[target]]
  ok <- eligible & !is.na(obs) & !is.na(expected)
  bad <- which(ok & obs != expected)
  year <- factor(y,levels=sort(unique(y)))
  write.csv(data.frame(year=y,id=x$VCF0006,x[inputs],expected,obs)[bad,],
            paste0("analysis/results/",target,"_diff.csv"),row.names=FALSE)
  data.frame(variable=target,year=levels(year),tested=as.vector(table(year[ok])),
             disagree=as.vector(table(year[bad])))
}
a <- x$VCF0101
p <- x$VCF0301
v <- x$VCF0706
u <- x$VCF0704
h <- x$VCF0707
tests <- rbind(
  compare("VCF0102","VCF0101",findInterval(a,c(17,25,35,45,55,65,75)),
          !y %in% c(1948,1954) & a %in% c(0,17:99)),
  compare("VCF0303","VCF0301",c(0,1,1,1,2,3,3,3)[match(p,0:7)]),
  compare("VCF0305","VCF0301",c(0,4,3,2,1,2,3,4)[match(p,0:7)]),
  compare("VCF0704","VCF0706",ifelse(v %in% 1:3,v,0),v %in% c(0:4,7)),
  compare("VCF0705","VCF0706",c(0,1,2,3,3,0)[match(v,c(0:4,7))]),
  compare("VCF0709",c("VCF0704","VCF0707"),2*(u-1)+h,u %in% 1:2 & h %in% 1:2))
for (v in paste0("VCF0",946:949)) {
  count <- x[[v]]
  expected <- ifelse(count==0,5,ifelse(count %in% 1:7,1,0))
  tests <- rbind(tests,compare(paste0(v,"a"),v,expected,count %in% 0:9))
}
print(subset(tests,disagree>0))
write.csv(tests,"analysis/results/consistency.csv",row.names=FALSE)
print(table(x$VCF0878[y==2024],useNA="always"))
print(table(x$VCF0017[y==2024],is.na(x$VCF0878[y==2024])))
third <- which(x$VCF0704==3 | x$VCF0706==3)
votes <- data.frame(year=y,id=x$VCF0006,x[c("VCF0704","VCF0705","VCF0706")])[third,]
votes <- subset(votes,!year %in% c(1968,1980,1992,1996))
raw <- read_dta("data/anes2004TS.dta")
votes$V045026 <- NA_integer_
i <- votes$year==2004
votes$V045026[i] <- as.numeric(raw$V045026[match(votes$id[i],raw$V040001)])
stopifnot(sum(i)==4,all(votes$V045026[i]==5))
write.csv(votes,"analysis/results/third_party.csv",row.names=FALSE)
contact <- which(x$VCF0948==0 & x$VCF0948a==0)
save_contact <- data.frame(year=y,id=x$VCF0006,x[c("VCF0901a","VCF0900",
    paste0("VCF0",928:935),"VCF0948","VCF0948a")])[contact,]
stopifnot(nrow(save_contact)==8,all(save_contact$year==1994))
write.csv(save_contact,"analysis/results/contact.csv",row.names=FALSE)
