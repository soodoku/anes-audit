library(data.table)
res <- function(name) fread(paste0("analysis/results/",name,".csv"))
r <- res("source_roster")
stopifnot(nrow(r)==33, sum(r$n)==73745, all(r[year>=1968,matched==n]),
          all(r[kind!="unavailable",matched+cdf_only==n & matched+source_only==positive_ids]))
c <- res("source_checks")
stopifnot(all(c$compared+c$only_source+c$only_cdf+c$both_blank==c$matched),
          all(c[variable=="VCF0006",different==0]))
ratings <- res("source_therm")
stopifnot(nrow(ratings)==15,all(ratings$compared>1000),
          all(ratings$compared==ratings$dem_matches),all(ratings$compared==ratings$rep_matches),
          all(ratings[year<=2012,cited_dem==rep]),all(ratings[year>=2016,cited_dem==dem]))
# Recover the within-person shift using only the transition table.
t <- res("timing")
m <- res("timing_means")
stopifnot(sum(t$N)==1521,t[pre!=post,sum(N)]==568,
          abs(t[,weighted.mean((post-pre)/2,N)]-diff(tail(m$mean,2)))<1e-9)
z <- res("survey_trend")
s <- res("survey_profiles")
stopifnot(z[wave=="Pew-2014" & sex==2,abs(all_missing-.275201)<1e-6],
          z[wave=="Pew-2014" & sex==2,selective>0.22 & selective<all_missing],
          all(z[!is.na(selective),selective<=all_missing]))
p <- res("pew_followup")
g <- res("gss_followup")
# Independent rereads use the raw questionnaire codes instead of the common adapter.
stopifnot(p[who==26,selective]==12, g[form==1 & items=="spending",skips]==36,
          abs(s[wave=="GSS-2008" & who=="57",missing]-36/238)<1e-10)
tests <- res("survey_tests")
stopifnot(all(tests$p_max*2000==round(tests$p_max*2000) |
              abs(tests$p_max*2000-round(tests$p_max*2000))<1e-8))

source("analysis/categories.R")
for (survey in c("ANES","GSS","Pew")) {
  fake <- data.table(wave=paste(survey,c(2000,2002,2004,2000,2004),sep="-"),
                     item="x",code=c(1,1,1,2,2),n=20L)
  lost <- vanished(fake)
  stopifnot(nrow(lost)==1,lost$code==2,lost$year==2002)
  fake[5,n:=19L]
  stopifnot(nrow(vanished(fake))==0)
}
language <- res("pew_language")
stopifnot(language[who==26,compared]==29, language[who==115,compared]==19,
          s[wave %like% "^Pew",.N]==147, all(s[wave %like% "^Pew",example]==""),
          all(language$metric=="selective"))

e <- new.env()
a <- e[[load("data/studies/timeseries_2016.rda",e)[1]]]
ratings <- as.matrix(a[which(a$V168251=="ANES0099"),paste0("V",161086:161091)])
stopifnot(nrow(ratings)==13,all(ratings[,1:2]>=0),sum(ratings==-89)==45,
          sum(rowSums(ratings==-89)==4)==9)
cat("Roster, source comparisons, transitions and survey checks passed.\n")
