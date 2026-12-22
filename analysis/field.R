library(haven)
p <- read_dta("data/anes_mergedfile_1972to1976.dta")
p <- p[p$V720021 != 0,]
stopifnot(nrow(p)==2705, !anyDuplicated(p$V720002))
p <- p[p$V720021<9999,]
t <- as.matrix(p[paste0("V720",253:266)])
stopifnot(all(t %in% 0:99))
pattern <- apply(t,1,paste,collapse=" ")
d <- data.frame(id=p$V720002, interviewer=p$V720021, area=p$V720009,
                dk=rowSums(t==98), blank=rowSums(t==99),
                flat=apply(t,1,function(v) all(v<=97) && length(unique(v))==1),
                pattern)
d$repeat_n <- ave(d$id,d$interviewer,d$pattern,FUN=length)
write.csv(d[d$repeat_n>1,],"analysis/results/repeats.csv",row.names=FALSE)
print(head(d[d$repeat_n>1,],10))
d$n <- 1
a <- aggregate(cbind(n,dk,blank,flat)~interviewer+area,d,sum)
a$missing <- (a$dk+a$blank)/(14*a$n)
write.csv(a,"analysis/results/interviewers.csv",row.names=FALSE)
print(head(subset(a[order(-a$missing),],n>=15),8))
print(tail(subset(a[order(-a$missing),],n>=15),5))
print(colSums(t>=98))
# Shuffle whole interviews, preserving correlated omissions and each caseload.
g <- interaction(d$area,d$interviewer,drop=TRUE)
n <- as.numeric(table(g))
m <- d$dk+d$blank
stat <- function(v) sum(as.vector(rowsum(v,g))^2/n)
set.seed(1972)
blocks <- split(seq_len(nrow(d)),interaction(d$area,as.numeric(p$V720003)%/%10,
                                              as.numeric(p$V720300),drop=TRUE))
blocks <- Filter(function(i) length(unique(g[i]))>1,blocks)
idx <- unlist(blocks,use.names=FALSE)
null <- replicate(1999,{
  tmp <- m
  tmp[idx] <- m[unlist(lapply(blocks,sample),use.names=FALSE)]
  stat(tmp)
})
print(c(total=nrow(d),movable=length(idx),observed=stat(m),max_null=max(null),
        p=(1+sum(null>=stat(m)))/2000))
print(table(d$repeat_n,d$dk+d$blank))
print(table(p$V720021[p$V720009==907],p$V720300[p$V720009==907]))
write.csv(data.frame(observed=stat(m),permuted=null),"analysis/results/shuffles.csv",row.names=FALSE)
