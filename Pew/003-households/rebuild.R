source("Pew/studies/files.R")
pairs <- data.table(year=c(2009:2011,2014,2016),people=c("Q102","Q137","Q128","Q155","Q123"),
                    children=c("Q101","Q136","Q127","Q156","Q124"))
households <- function(i) {
  r <- pairs[i]
  cn <- if(r$year==2016) "country" else "COUNTRY"
  a <- pew(r$year,col_select=tidyselect::all_of(c(cn,r$people,r$children)))
  p <- a[[r$people]]
  k <- a[[r$children]]
  stopifnot(grepl("including yourself",attr(p,"label")),grepl("children under",attr(k,"label")))
  d <- data.table(country=as.character(as_factor(a[[cn]])),people=as.numeric(p),children=as.numeric(k))
  d <- d[people %in% 1:97 & children %in% 0:97]
  d[,.(year=r$year,total_field=r$people,child_field=r$children,
       pairs=.N,more=sum(children>people),equal=sum(children==people),
       negative_adults=sum(people-children<0)),by=country]
}
out <- rbindlist(lapply(seq_len(nrow(pairs)),households))
fwrite(out,"Pew/003-households/counts.csv")
print(out[,.(pairs=sum(pairs),more=sum(more),equal=sum(equal)),by=year])
print(head(out[order(-more)],8))
