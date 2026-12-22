# Each adapter supplies only respondents eligible for the same battery.
# The permutation unit is the entire response row, never an individual item.
audit_wave <- function(survey,year,x,who,area,sex,education,minutes,outcome,weight=rep(1,nrow(x)),
                       reference=rep(NA,nrow(x)),draws=1999) {
  wave <- paste(survey,year,sep="-")
  stopifnot(all(c(length(who),length(area),length(sex),length(education),length(minutes),
                  length(outcome),length(weight),length(reference))==nrow(x)),all(weight>0))
  miss <- rowMeans(is.na(x))
  unique_n <- apply(x,1,function(v) length(unique(v[!is.na(v)])))
  d <- data.table(wave,who=as.character(who),area,sex,education,minutes,outcome,weight,
                  miss,empty=miss==1,unique_n,selective=miss==1 & reference,
                  answers=apply(x,1,function(v) paste(ifelse(is.na(v),".",v),collapse=" ")))
  d[is.na(reference),selective:=NA]
  trend <- d[,.(n=.N,missing=weighted.mean(miss,weight),all_missing=weighted.mean(empty,weight),
               selective=weighted.mean(selective,weight),mean=weighted.mean(outcome,weight,na.rm=TRUE)),
             by=.(wave,sex)]
  categories <- rbindlist(lapply(seq_len(ncol(x)),function(i) {
    data.table(wave,item=colnames(x)[i],code=x[,i])[,.(n=.N),by=.(wave,item,code)]
  }))
  d <- d[!is.na(who) & !is.na(area) & !is.na(sex) & !is.na(education)]
  if (!nrow(d)) return(list(trend=trend,categories=categories))
  # Only compare assignments between interviewers in the same block.
  d[,block:=.GRP,by=.(area,sex,education)]
  d[,shared:=uniqueN(who)>1,by=block]
  d[,peer:=sum(miss),by=block]
  d[,block_n:=.N,by=block]
  d[,peer:=(peer-sum(miss))/(block_n-.N),by=.(block,who)]
  full <- mean(d$outcome,na.rm=TRUE)
  total <- sum(d$outcome,na.rm=TRUE)
  valid <- sum(!is.na(d$outcome))
  profile <- d[,.(n=.N,women=mean(sex==2),low_education=mean(education==1),
                    missing=mean(miss),all_missing=sum(empty),diversity=mean(unique_n),
                    median_duration=median(minutes,na.rm=TRUE),shared_n=sum(shared),
                    local_own=mean(miss[shared]),local_peer=mean(peer[shared]),
                    full,without=(total-sum(outcome,na.rm=TRUE))/(valid-sum(!is.na(outcome))),
                    example=answers[which.max(miss)]),by=.(wave,who)]
  profile[,shift:=without-full]
  if (startsWith(survey,"Pew")) {
    fwrite(profile[,.(wave,who,example)],sprintf("data/%s_examples_%s.csv",tolower(survey),year))
    profile[,example:=NA_character_]
  }
  test <- function(value,metric) {
    # Condition also on availability of timing when studying duration.
    a <- d[is.finite(value)]
    a[,v:=value[is.finite(value)]]
    if (!nrow(a)) return(NULL)
    a <- a[,if(uniqueN(who)>1) .SD,by=block]
    if (!nrow(a)) return(NULL)
    a[,resid:=v-mean(v),by=block]
    g <- as.integer(factor(a$who))
    groups <- levels(factor(a$who))
    n <- tabulate(g)
    keep <- n>=10
    if (!any(keep)) return(NULL)
    # Reorder by block once so independent random keys permute only within blocks.
    a <- a[order(block)]
    g <- as.integer(factor(a$who))
    b <- a$block
    v <- a$resid
    stat <- function(z) as.numeric(rowsum(z,g))/sqrt(n)
    observed <- stat(v)
    null <- replicate(draws,stat(v[order(b,runif(length(b)),method="radix")]))
    largest <- apply(abs(null[keep,,drop=FALSE]),2,max)
    data.table(wave,who=groups[keep],metric,compared=n[keep],
               difference=observed[keep]/sqrt(n[keep]),
               p_max=vapply(abs(observed[keep]),function(s) (1+sum(largest>=s-1e-10))/(1+draws),0.0))
  }
  checks <- rbindlist(list(test(d$miss,"missing"),test(d$unique_n,"diversity"),
                           test(d$minutes,"duration"),test(d$selective,"selective")))
  list(trend=trend,categories=categories,profiles=profile,tests=checks)
}
