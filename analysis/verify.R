source("analysis/cdf.R")
library(haven)
x <- read_dta(cdf_bytes(),col_select=c(VCF0004,VCF0006,VCF0009x,VCF0415,VCF0425,VCF0427,VCF0414))
x[] <- lapply(x, zap_labels)
z <- subset(x,VCF0004==2008)
with(z,{
  ok <- VCF0425<=97 & VCF0427<=97
  print(table(ok,VCF0415>=98))
  print(table(VCF0414[!ok],VCF0415[!ok]))
  print(table(VCF0415[!ok],pmin(99,pmax(VCF0425,VCF0427))[!ok]))
  print(c(direct=weighted.mean(VCF0425[ok]>VCF0427[ok],VCF0009x[ok]),high=sum(VCF0415[ok]>=98)))
  stopifnot(sum(!ok)==736, all(VCF0415[ok]==50+ceiling((VCF0425[ok]-VCF0427[ok])/2)))
})
stopifnot(all(z$VCF0415[z$VCF0414>=98]==z$VCF0414[z$VCF0414>=98]),
          sum(z$VCF0414>=98)==736)
for (v in c("0290","0291","0412","0413","0414","0415")) {
  a <- subset(read.csv(paste0("analysis/results/",v,".csv")),year==2020)
  expected <- if (as.integer(v)%%2==0) (a[,3]+a[,4])/2 else (a[,3]-a[,4]+100)/2
  stopifnot(all(a$obs==round(expected)),all(a$obs==a$pred-1))
}

# In 2020 the Sources lines cite presidential ratings, while Notes cite VP ratings.
ratings <- read_dta(cdf_bytes(), col_select = c(
  VCF0004, VCF0414, VCF0415, VCF0424, VCF0425, VCF0426, VCF0427
))
ratings[] <- lapply(ratings, zap_labels)
common <- subset(ratings, VCF0004 == 2020 & VCF0424 %in% 0:97 &
                   VCF0425 %in% 0:97 & VCF0426 %in% 0:97 & VCF0427 %in% 0:97)
matches <- with(common, data.frame(
  variable = c("VCF0414", "VCF0415"),
  cases = nrow(common),
  notes = c(sum(VCF0414 == round((VCF0425 + VCF0427) / 2)),
            sum(VCF0415 == round((VCF0425 - VCF0427 + 100) / 2))),
  sources = c(sum(VCF0414 == round((VCF0424 + VCF0426) / 2)),
              sum(VCF0415 == round((VCF0424 - VCF0426 + 100) / 2)))
))
stopifnot(all(matches$notes == matches$cases), all(matches$sources < matches$notes))
write.csv(matches, "analysis/results/vp_sources.csv", row.names = FALSE)
