source("analysis/cdf.R")
library(data.table)
library(haven)
library(readxl)
fec <- as.data.table(read_excel("data/fec2016.xlsx",sheet="2016 US House Results by State",
                                col_types="text",.name_repair="minimal"))
setnames(fec,seq_along(fec),paste0("col",seq_along(fec)))
# General votes or an explicit unopposed entry avoid counting primary losers. Keep one positive
# witness per district even when the candidate appears on several party lines.
# KS-01 lists write-in votes for the incumbent who lost the primary.
inc <- fec[col6=="(I)" & col11!="R/W" & (grepl("^[1-9][0-9]*$",col16) | col16=="Unopposed") & !is.na(col9),
           .(state=col2,district=pmax(1L,as.integer(col4)),candidate=col9,fec_id=col5,surname=col8,party=substr(col11,1,1))]
stopifnot(inc[,all(uniqueN(fec_id)==1),by=.(state,district)][,all(V1)])
inc <- unique(inc,by=c("state","district"))
x <- as.data.table(read_dta(cdf_bytes(),
       col_select=c(VCF0004,VCF0006,VCF0900,VCF0902,VCF0903,VCF0904)))
e <- new.env()
a <- e[[load("data/studies/timeseries_2016.rda",e)[1]]]
d <- x[VCF0004==2016,lapply(.SD,zap_labels)]
j <- match(d$VCF0006,a$V160001)
stopifnot(!anyNA(j),!anyDuplicated(j))
d[,state:=as.character(a$V161010e[j])]
d[,district:=as.integer(a$V161010f[j])]
d[,study:=as.numeric(a$V168516[j])]
d[,dem:=a$V168517[j]]
d[,rep:=a$V168519[j]]
stopifnot(all(d$district==d$VCF0900),all(ifelse(d$study==-4,99,d$study)==d$VCF0902),
          all((d$VCF0903==2)==(d$study %in% 51:59)),all((d$VCF0904==0)==(d$VCF0903==2)))
d <- merge(d,inc,by=c("state","district"),all.x=TRUE)
print(table(d$VCF0903,!is.na(d$candidate)))
# Same party and a whole surname, ignoring punctuation and case.
normalize <- function(x) paste0(" ",trimws(gsub("[^a-z]+"," ",tolower(chartr("áÁ","aA",x))))," ")
d[,name_match:=FALSE]
d[party %in% c("D","R") & !is.na(surname),name_match:=
    mapply(function(s,v) grepl(s,v,fixed=TRUE),normalize(surname),
           normalize(ifelse(party=="D",dem,rep)))]
districts <- d[,.(n=.N,open=sum(VCF0903==2),running=sum(VCF0903==1),
                  race55=sum(VCF0902==55),no_incumbent=sum(VCF0904==0),same_name=sum(name_match)),
               by=.(state,district,candidate,fec_id)][order(-open)]
print(head(districts[!is.na(candidate)]))
print(districts[!is.na(candidate)&open>0,.(districts=.N,people=sum(open),mixed=sum(running>0))])
fwrite(districts,"analysis/results/house2016.csv")
conflicts <- districts[open>0 & !is.na(candidate)]
stopifnot(nrow(conflicts)==259,sum(conflicts$open)==2632,all(conflicts$running==0),
          all(conflicts$no_incumbent==conflicts$open),
          districts[state=="KS" & district==4,same_name]==48,
          districts[state=="KS" & district==1,is.na(candidate)])
mismatch <- d[VCF0903==2 & !is.na(candidate) & !name_match,
              .(n=.N),by=.(state,district,candidate,party,anes_name=ifelse(party=="D",dem,rep))]
print(mismatch)
fwrite(mismatch,"analysis/results/house_names.csv")
stopifnot(sum(conflicts$same_name)==2596,nrow(mismatch)==5,sum(mismatch$n)==36)
