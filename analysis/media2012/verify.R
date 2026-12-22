result <- function(name) read.csv(file.path("results", paste0(name, ".csv")))
b <- result("batteries")
web <- subset(b, battery == "websites" & mode == "Web")
stopifnot(nrow(b) == 8, all(b$route_conflicts == 0), all(b$conflicting == 0),
          nrow(web) == 1, web$eligible == 1947, web$none_unavailable == 1947,
          web$refusal == 453, web$unexplained_blank == 1)
p <- result("profile")
stopifnot(sum(p$n) == 4599, sum(p$n[p$connection == "Dial-Up"]) == 340,
          sum(p$n[p$connection == "Dial-Up" & p$group == "Web no"]) == 243)
candidates <- result("comparisons")
stopifnot(nrow(candidates) == 18, all(abs(candidates$net - candidates$aligned + candidates$opposing) < 1e-10))
f <- read.csv("../../../partisan_broadband/tabs/figure4.csv")
m <- result("matching")
stopifnot(nrow(m) == 8, all(abs(m$net - m$aligned + m$opposing) < 1e-10))
for (p in c("Democrat", "Republican")) {
  for (s in c("party","pooled")) {
    r <- subset(m, spec == s & party == p)
    z <- f[f$pid2 == p, ]
    rate <- if (s == "party") z$within.rate else z$rate
    liberal <- z$y == "libmedia"
    broadband <- z$broadband == "Broadband"
    diff_rate <- function(i) rate[i & broadband] - rate[i & !broadband]
    same <- liberal == (p == "Democrat")
    stopifnot(nrow(r) == 1, abs(r$aligned - diff_rate(same)) < 1e-10,
              abs(r$opposing - diff_rate(!same)) < 1e-10)
  }
}
stopifnot(identical(m$dialup, c(179L,93L,169L,86L,85L,52L,78L,44L)))
cat("Verified routing, connection groups and matched comparisons.\n")
