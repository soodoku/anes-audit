if (file.exists("check.R")) setwd("../..")
x <- read.csv("GSS/005-sexfreq/counts.csv")
a <- subset(x, group=="all" & year %in% c(2010,2012,2014))
print(a)
stopifnot(nrow(a)==3, all(a$zero_partners==c(427,405,537)),
          all(a$positive==c(29,0,29)), all(a$skipped==c(0,405,0)),
          all(a$answers==c(1752,1196,2223)), all(a$never==c(440,35,571)),
          all(a$frequency==c(20.67,3.10,22.32)), a$assumed_zero[2]==23.08,
          all(x$skipped[x$year!=2012]==0))
