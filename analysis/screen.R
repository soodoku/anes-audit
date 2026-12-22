source("analysis/cdf.R")
library(haven)
if (!exists("x")) x <- read_dta(cdf_bytes())
y <- x$VCF0004
years <- sort(unique(y))
save_csv <- function(d, name) write.csv(d, paste0("analysis/results/",name,".csv"),row.names=FALSE)

# pdftotext -layout keeps variable headings at the left margin and indents prose.
book <- readLines("data/book",warn=FALSE)
starts <- grep("^ ?VCF[0-9]{4}[a-zA-Z]? +",book)
keys <- sub("^ ?(VCF[0-9]{4}[a-zA-Z]?).*","\\1",book[starts])
ends <- c(starts[-1]-1,length(book))
blocks <- Map(function(i,j) trimws(book[i:j]),starts,ends)
names(blocks) <- keys

dictionary <- function(b) {
  begin <- grep("^(Valid|Missing) +",b)
  if (!any(grepl("^Valid +-?[0-9]",b))) return(integer())
  end <- which(seq_along(b)>begin[1] & grepl("^(Notes|Weight|Sources) +",b))
  lines <- b[begin[1]:(min(c(end,length(b)+1))-1)]
  lines <- sub("^(Valid|Missing) +","",lines)
  # Leave dotted scales, open ranges and complex lists for manual review.
  if (any(grepl("^\\.|^-?[0-9]+ *[-–,]",lines))) return(integer())
  lines <- grep("^-?[0-9]+\\.([^0-9]|$)",lines,value=TRUE)
  unique(as.integer(sub("\\..*","",lines)))
}
pdf <- lapply(blocks,dictionary)
# VCF9241 prints only the endpoints of the 0-10 scale, split across pages.
pdf$VCF9241 <- union(pdf$VCF9241,0:10)
source_years <- function(b) {
  start <- grep("^Sources +",b)
  if (!length(start)) return(integer())
  s <- sub("^Sources +","",b[start[1]:length(b)])
  as.integer(substr(grep("^(19|20)[0-9]{2}:",s,value=TRUE),1,4))
}
sources <- lapply(blocks,source_years)
print(list(no_heading=setdiff(names(x),keys),extra_heading=setdiff(keys,names(x)),
           duplicate=keys[duplicated(keys)]))
scan_one <- function(v) {
  raw <- x[[v]]
  lab <- attr(raw,"labels")
  codes <- pdf[[v]]
  values <- as.numeric(raw)
  actual <- sort(unique(values))
  meta <- data.frame(variable=v,heading=v %in% keys,labels=length(lab),
                     pdf_codes=length(codes),distinct=length(actual),
                     source_years=length(sources[[v]]))
  active <- sort(unique(y[!is.na(values)]))
  src <- sources[[v]]
  gaps <- if (length(src)) data.frame(variable=v,year=years,listed=years %in% src,
                                       present=years %in% active)
  if (length(actual)>150 || !length(active))
    return(list(meta=meta,gaps=gaps))
  all <- sort(unique(c(actual,unname(lab),codes)))
  index <- match(values,all) + length(all)*(match(y,active)-1L)
  counts <- matrix(tabulate(index,nbins=length(all)*length(active)),nrow=length(all))
  long <- data.frame(variable=v,year=rep(active,each=length(all)),code=all,
                     n=as.vector(counts),stata=if(length(lab)) all %in% lab else NA,
                     pdf=if(length(codes)) all %in% codes else NA)
  # A category present at least 20 times in both adjacent active waves vanishes.
  long$lost <- FALSE
  if (length(active)>2) {
    mid <- 2:(length(active)-1)
    long$lost[long$year %in% active[mid]] <- as.vector(
      counts[,mid,drop=FALSE]==0 & counts[,mid-1,drop=FALSE]>=20 &
        counts[,mid+1,drop=FALSE]>=20)
  }
  list(meta=meta,gaps=gaps,counts=long)
}
out <- lapply(names(x)[vapply(x,is.numeric,logical(1))],scan_one)
combine <- function(field) do.call(rbind,lapply(out,"[[",field))
save_csv(combine("meta"),"dictionary_coverage")
save_csv(subset(combine("gaps"),listed!=present),"source_year_flags")
freq <- combine("counts")
# Many scales label only endpoints. Keep their full support in the counts,
# but restrict the exception queue to parsed lists or sparse label gaps.
freq$unlabeled <- ave(as.integer(freq$n>0 & !is.na(freq$stata) & !freq$stata),
                      freq$variable, freq$year, FUN=sum)
save_csv(subset(freq,n>0 & ((!stata & unlabeled<=4 & (pdf | is.na(pdf))) | !pdf)),"code_flags")
save_csv(subset(freq,n>0),"observed_codes")
save_csv(subset(freq,lost),"vanished")
save_csv(subset(freq,n==0 & (stata | pdf)),"absent_codes")
save_csv(subset(freq,variable=="VCF0878"),"adoption")
stopifnot(0 %in% pdf$VCF0502, all(c(1,5,8,9) %in% pdf$VCF0878), !2 %in% pdf$VCF0878,
          all(0:9 %in% pdf$VCF0017))
ratings <- c("VCF9201","VCF9202","VCF9207","VCF9208")
m <- as.matrix(x[ratings])
invalid <- which(rowSums(m>10,na.rm=TRUE)>0)
save_csv(data.frame(year=y,id=x$VCF0006,m)[invalid,],"rating_exceptions")
neg <- lapply(names(x),function(v) {
  z <- x[[v]]
  if (!is.numeric(z)) return(NULL)
  i <- which(y==2024 & z==-1)
  if (length(i)) data.frame(variable=v,count=length(i),
                            same_as_adoption_blank=identical(i,which(y==2024 & is.na(x$VCF0878))))
})
save_csv(do.call(rbind,neg),"minus_one")
stopifnot(!anyDuplicated(keys),setequal(keys,setdiff(names(x),"Version")),
          sum(x$VCF0878==2,na.rm=TRUE)==1130, sum(m>10,na.rm=TRUE)==8)
