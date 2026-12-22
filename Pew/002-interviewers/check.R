if (file.exists("check.R")) setwd("../..")
x <- subset(read.csv("analysis/results/pew_followup.csv"),who %in% c(14,26))
p <- subset(read.csv("analysis/results/pew_language.csv"),who==26)
stopifnot(nrow(x)==2,all(x$women==x$n),x$missing[x$who==14]==0,
          abs(x$missing[x$who==26]-106/145)<1e-8,x$selective[x$who==26]==12,
          nrow(p)==1,p$p_max==0.0005)
print(x)
