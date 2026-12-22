if (file.exists("check.R")) setwd("../..")
x <- read.csv("GSS/002-interviewer-tenure/counts.csv")
stopifnot(nrow(x)==3,all(x$ten_plus==c(234,0,225)),x$year[2]==2010,
          x$at_191_days[2]==1279,x$ids_at_191_days[2]==123,x$max_years[2]==9)
print(x)
p <- read.csv("GSS/002-interviewer-tenure/panels.csv")
stopifnot(nrow(p)==9,all(p$at_191_days[p$year==2010]==c(783,919,1279)),
          all(p$at_191_days[p$year!=2010]==0))
print(p)
