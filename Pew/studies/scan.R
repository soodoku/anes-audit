source("Pew/studies/files.R")
map <- fread("analysis/pew.csv")[,.(year,weight,sex,us,china)]
map <- rbind(map,data.table(year=2016:2017,weight="weight",sex=c("q107","sex"),
                             us=c("Q10A","fav_US"),china=c("Q10B","fav_China")))
scan <- function(i) {
  r <- map[i]
  y <- r$year
  a <- pew(y)
  cat(y,nrow(a),ncol(a),"\n")
  cn <- names(a)[tolower(names(a))=="country"]
  country <- as.character(as_factor(a[[cn]]))
  country[country=="Palestinian territories"] <- "Palestinian Territories"
  sex <- as.numeric(a[[r$sex]])
  w <- as.numeric(a[[r$weight]])
  stopifnot(!anyNA(country),all(sex %in% 1:2),all(is.finite(w)),all(w>=0))
  items <- rbindlist(lapply(c("us","china"),function(item) {
    v <- a[[r[[item]]]]
    stopifnot(grepl(if(item=="us") "United States" else "China",attr(v,"label"),ignore.case=TRUE))
    t <- data.table(country,sex,w,code=as.numeric(v))
    stopifnot(all(is.na(t$code) | t$code %in% c(1:4,8,9)))
    t <- t[code %in% c(1:4,8,9)]
    t[,.(year=y,item,field=r[[item]],n=.N,codes=paste(sort(unique(code)),collapse=" "),
         favorable=weighted.mean(code<=2,w),unfavorable=weighted.mean(code %in% 3:4,w),
         dk=weighted.mean(code==8,w),refusal=weighted.mean(code==9,w),
         missing=weighted.mean(code>=8,w)),by=.(country,sex)]
  }))
  # Only numeric, labeled fields. Publish aggregate code comparisons, never open text.
  fields <- rbindlist(lapply(names(a),function(k) {
    v <- a[[k]]
    labs <- attr(v,"labels")
    if (!is.numeric(v) || !length(labs) || length(labs)>50) return(NULL)
    z <- unique(as.numeric(v[!is.na(as.numeric(v))]))
    if (length(z)>50) return(NULL)
    data.table(year=y,field=k,
               values=paste(sort(z),collapse=" "),dictionary=paste(sort(labs),collapse=" "),
               unlabeled=paste(sort(setdiff(z,labs)),collapse=" "),
               unused=paste(sort(setdiff(labs,z)),collapse=" "))
  }))
  list(items=items,fields=fields,roster=data.table(year=y,records=nrow(a),countries=uniqueN(country),
                                                  fields=ncol(a),profiled=nrow(fields)))
}
result <- lapply(seq_len(nrow(map)),scan)
for (k in c("items","fields","roster")) fwrite(rbindlist(lapply(result,"[[",k)),paste0("Pew/studies/",k,".csv"))
