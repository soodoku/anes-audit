source("analysis/cdf.R")
source("GSS/studies/files.R")
source("Pew/studies/files.R")

estimate <- function(x, w) {
  stopifnot(!anyNA(x), all(is.finite(w)), all(w >= 0), sum(w) > 0)
  data.frame(n=length(x), yes=sum(x), raw=round(100*mean(x), 2),
             weighted=round(100*weighted.mean(x, w), 2))
}
save_table <- function(x, name) {
  fwrite(x, paste0("analysis/press/", name, ".csv"))
  print(as.data.frame(x), row.names=FALSE)
}

gss <- rbindlist(lapply(seq(2008, 2018, 2), function(y) {
  a <- annual(y)
  b <- subset(a, age >= 18 & age <= 29 & sex == 1)
  f <- b$sexfreq == 0
  p <- b$partners == 0
  both <- !is.na(f) & !is.na(p)
  w <- as.numeric(b$wtssall)
  row <- function(question, x, keep) {
    data.frame(year=y, question, estimate(x[keep], w[keep]))
  }
  rbind(row("frequency", f, !is.na(f)), row("partners", p, !is.na(p)),
        row("frequency_both", f, both), row("partners_both", p, both),
        row("zero_partners_positive_frequency", p & !f, both),
        row("positive_partners_zero_frequency", !p & f, both))
}))
save_table(gss, "gss")

a <- pew(2014, col_select=c(COUNTRY, weight, Q15A, Q15H, Q46B, Q46D))
b <- a[as.character(as_factor(a$COUNTRY))=="Pakistan", ]
items <- c("Q15A","Q15H","Q46B","Q46D")
ratings <- sapply(b[items], as.numeric)
stopifnot(all(ratings %in% c(1:4,8,9)))
parts <- sapply(1:2, function(code) {
  weighted.mean(ratings[,"Q46B"]==code, as.numeric(b$weight))*100
})
stopifnot(all(round(parts,2)==c(1.68,9.67)),sum(round(parts))==12,round(sum(parts))==11)
complete <- rowSums(ratings <= 4)==4
pak <- rbindlist(lapply(items, function(q) {
  x <- ratings[,q]
  row <- function(base, keep) {
    data.frame(item=q, base, estimate(x[keep]<=2, as.numeric(b$weight)[keep]))
  }
  rbind(row("all", rep(TRUE,nrow(b))), row("rated", x<=4), row("four", complete))
}))
save_table(pak, "pew")

a <- read_dta(cdf_bytes(), col_select=c(VCF0004, VCF0301, VCF0218, VCF0224, VCF0009z))
anes <- rbindlist(lapply(seq(2000, 2020, 4), function(y) {
  b <- subset(a, VCF0004==y)
  id <- as.numeric(b$VCF0301)
  other <- ifelse(id<4, as.numeric(b$VCF0224), as.numeric(b$VCF0218))
  w <- as.numeric(b$VCF0009z)
  row <- function(group, codes) {
    keep <- id %in% codes & other %in% 0:97
    data.frame(year=y, group, estimate(other[keep]==0, w[keep]))
  }
  rbind(row("identifiers", c(1,2,6,7)), row("including_leaners", c(1:3,5:7)),
        row("strong_only", c(1,7)))
}))
save_table(anes, "anes")
