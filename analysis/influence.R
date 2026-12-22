library(haven)
panel <- read_dta("data/anes_mergedfile_1972to1976.dta")
study <- read_dta("data/anes2004TS.dta")
# Keep each year's own interviewer roster. The merged file includes panel cases.
wave <- function(data, year, interviewer, area, items, pair) {
  ids <- data[[interviewer]]
  use <- ids>0 & ids<999999999 & ids!=9999 & !is.na(ids)
  id <- as.numeric(ids[use])
  place <- as.numeric(data[[area]][use])
  place[place==0] <- NA
  t <- as.matrix(data[use,items])
  if (year==2004) {
    stopifnot(all(t %in% c(0:100,777,888,889)))
    t[t>100] <- NA
  } else {
    stopifnot(all(t %in% 0:99))
    t[t>97] <- NA
  }
  pattern <- apply(as.matrix(data[use,items]),1,paste,collapse=" ")
  good <- rowSums(!is.na(t))
  repeated <- apply(t,1,function(r) max(c(0,table(r))))
  responses <- pattern
  copies <- ave(rep(1,length(id)),id,responses,FUN=sum)
  values <- cbind(missing=1-good/ncol(t), all_missing=as.numeric(good==0),
                  midpoint=rowMeans(t==50,na.rm=TRUE),
                  uniform=ifelse(good>=8,as.numeric(repeated==good),NA),
                  duplicate=ifelse(good>=8,as.numeric(copies>1),NA),
                  mean_rating=rowMeans(t,na.rm=TRUE))
  if (length(pair)) values <- cbind(values,dem_minus_rep=t[,pair[1]]-t[,pair[2]])
  rows <- split(seq_along(id),id)
  do.call(rbind,lapply(colnames(values),function(metric) {
    v <- values[,metric]
    total <- sum(v,na.rm=TRUE)
    n <- sum(!is.na(v))
    full <- total/n
    sums <- sapply(rows,function(i) sum(v[i],na.rm=TRUE))
    size <- sapply(rows,function(i) sum(!is.na(v[i])))
    shift <- (total-sums)/(n-size)-full
    # Compare to the other interviewers in the same sampling area, weighted
    # by this interviewer's own allocation of usable respondents across areas.
    eligible <- which(!is.na(v) & !is.na(place))
    area_sum <- ave(v[eligible],place[eligible],FUN=sum)
    area_n <- ave(v[eligible],place[eligible],FUN=length)
    own_sum <- ave(v[eligible],place[eligible],id[eligible],FUN=sum)
    own_n <- ave(v[eligible],place[eligible],id[eligible],FUN=length)
    peer <- rep(NA_real_,length(id))
    peer[eligible] <- ifelse(area_n-own_n>=5,(area_sum-own_sum)/(area_n-own_n),NA)
    same <- sapply(rows,function(i) mean(v[i]-peer[i],na.rm=TRUE))
    overlap <- sapply(rows,function(i) sum(is.finite(peer[i])))
    single <- data.frame(year,metric,removed=1,id=names(rows),caseload=lengths(rows),
                         usable=size,own=sums/size,overlap,peer_gap=same,
                         n,full,without=full+shift,shift)
    groups <- lapply(c(-1,1),function(sign) {
      j <- head(order(-sign*shift),3)
      j <- j[sign*shift[j]>0]
      if (length(j)<2) return(NULL)
      without <- (total-sum(sums[j]))/(n-sum(size[j]))
      data.frame(year,metric,removed=length(j),id=paste(names(rows)[j],collapse=" + "),
                 caseload=sum(lengths(rows)[j]),usable=sum(size[j]),own=sum(sums[j])/sum(size[j]),
                 overlap=NA,peer_gap=NA,n,full,without,shift=without-full)
    })
    rbind(single,do.call(rbind,groups))
  }))
}
out <- rbind(wave(panel,1972,"V720021","V720009",paste0("V720",253:266),c(2,3)),
             wave(panel[panel$V742003>0,],1974,"V742022","V742010",paste0("V742",338:355),NULL),
             wave(panel[panel$V763003>0,],1976,"V763022","V763010",paste0("V763",297:312),c(2,3)),
             wave(study,2004,"V042101","V041206",paste0("V0430",38:51),c(2,1)))
write.csv(out,"analysis/results/influence.csv",row.names=FALSE)
print(subset(out,removed>1 & metric %in% c("missing","dem_minus_rep")))
print(head(subset(out[order(-abs(out$peer_gap)),],metric=="missing" & overlap>=15),8))
print(head(subset(out[order(-out$own),],metric %in% c("uniform","duplicate") & usable>=10),6))

# Repeat the selection itself in each shuffle. Geography and caseload stay fixed.
set.seed(2004)
k <- study$V043039
b <- study$V043038
ok <- k<=100 & b<=100
gap <- as.numeric(k[ok]-b[ok])
area <- study$V041206[ok]
group <- as.integer(factor(study$V042101[ok]))
blocks <- split(seq_along(gap),area)
blocks <- Filter(function(i) length(unique(group[i]))>1,blocks)
idx <- unlist(blocks,use.names=FALSE)
n <- tabulate(group)
selected <- function(v) {
  sums <- as.vector(rowsum(v,group))
  shifts <- (sum(v)-sums)/(length(v)-n)-mean(v)
  j <- order(shifts,decreasing=TRUE)[1:3]
  c(one=max(shifts),three=mean(v[!group %in% j])-mean(v))
}
obs <- selected(gap)
null <- replicate(1999,{
  v <- gap
  v[idx] <- gap[unlist(lapply(blocks,sample),use.names=FALSE)]
  selected(v)
})
stopifnot(isTRUE(all.equal(unname(obs[2]),max(subset(out,year==2004 &
  metric=="dem_minus_rep" & removed==3)$shift))))
save <- data.frame(removed=c(1,3),movable=length(idx),observed=obs,
                   median=apply(null,1,median),p=(1+rowSums(null>=obs-1e-10))/2000)
write.csv(save,"analysis/results/selection.csv",row.names=FALSE)
print(save)
# Check the subtraction against direct deletion and inspect actual repeat content.
stopifnot(isTRUE(all.equal(obs[1],c(one=mean(gap[study$V042101[ok]!=30053606])-mean(gap)))))
for (yr in c(1974,1976)) {
  use <- if (yr==1974) panel$V742003>0 else panel$V763003>0
  items <- if (yr==1974) paste0("V742",338:355) else paste0("V763",297:312)
  interviewer <- if (yr==1974) panel$V742022 else panel$V763022
  t <- as.matrix(panel[items])
  keep <- use & rowSums(t<98)>=8
  keys <- data.frame(id=interviewer[keep],t[keep,])
  repeated <- duplicated(keys) | duplicated(keys,fromLast=TRUE)
  stopifnot(sum(repeated)==if (yr==1974) 2 else 4, all(keys[repeated,-1]==50))
}
