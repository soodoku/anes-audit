if (file.exists("check.R")) setwd("../..")
x <- read.csv("ANES/024-trust-codes/counts.csv")
k <- subset(x,code==3)
stopifnot(nrow(k)==2,k$year[1]==1968,k$year[2]==1970,
          grepl("SOME OF THE TIME",k$label[1]),grepl("MOST OF THE TIME",k$label[2]),
          all(k$n==c(527,773)))
print(k)
