library(haven)
root <- "../../../partisan_broadband/data"
path <- file.path(root, "local/data/CopyOfanes_timeseries_2012.sav")
stopifnot(unname(tools::md5sum(path)) == "ecfcaeafe99fbdb210d136e2496e6776")
a <- read_sav(path, col_select = matches(paste0(
  "^(caseid|version|mode|weight_full|profile_completed|admin_pre_web1_iwdatebeg|",
  "pid_self|pid_strong|pid_lean|pid_x|dem2_inet.*|profile_inet.*|prmedia_wkinews|medsrc_.*)$")))
a <- as.data.frame(lapply(a, zap_labels))
stopifnot(nrow(a) == 5914, !anyDuplicated(a$caseid),
          all(a$version == "ANES2012TimeSeries_version20140310"))
dir.create("results", showWarnings = FALSE)
save_csv <- function(x, name) write.csv(x, paste0("results/", name, ".csv"), row.names = FALSE)

# Reconstruct the directional categories directly, including missing strength and lean answers.
pid <- with(a, ifelse(pid_self %in% 1:2,
             ifelse(pid_strong %in% 1:2, ifelse(pid_self == 1, pid_strong, 8 - pid_strong), -2),
             ifelse(pid_lean == -1, -2, ifelse(pid_lean == 3, 3, ifelse(pid_lean == 1, 5, 4)))))
stopifnot(all(pid == a$pid_x), all((a$dem2_inettyp != -1) == (a$dem2_inethome == 1)))
a$interview <- ifelse(a$mode == 1, "FTF", "Web")
batteries <- c(websites = "inet", radio = "radio", printnews = "newsp", inetnews = "newsp")
checks <- lapply(names(batteries), function(b) {
  prefix <- paste0("medsrc_", b, "_")
  items <- grep(paste0("^", prefix, "([0-9]+|othweb|othnews)$"), names(a), value = TRUE)
  stopifnot(length(items) >= 15)
  screen <- a[[paste0("medsrc_campsrcs_", batteries[[b]])]] == 1
  dk <- a[[paste0(prefix, "dkrf")]]
  none <- a[[paste0(prefix, "none")]]
  selected <- rowSums(a[items] == 1)
  bad <- rowSums((a[items] >= 0) != screen) > 0
  do.call(rbind, lapply(c("FTF", "Web"), function(mode) {
    m <- a$interview == mode
    i <- screen & m
    data.frame(battery = b, mode, eligible = sum(i), route_conflicts = sum(m & bad),
               selected = sum(i & selected > 0), none = sum(i & none == 1),
               none_unavailable = sum(i & none == -1), dk = sum(i & dk == 1),
               refusal = sum(i & dk == 2),
               conflicting = sum(i & selected > 0 & (dk > 0 | none == 1)),
               unexplained_blank = sum(i & selected == 0 & dk <= 0 & none != 1))
  }))
})
save_csv(do.call(rbind, checks), "batteries")

load(file.path(root, "original/CopyOfanes_timeseries_2012.sav"))
d <- a[as.integer(rownames(formatch)), ]
d$party <- as.character(formatch$pid2)
d$connection <- as.character(formatch$broadband)
d$group <- ifelse(d$mode == 1, "FTF", ifelse(d$profile_inetaccess == 0, "Web no", "Web yes"))
d$profile_before <- d$mode == 2 & d$profile_completed < as.numeric(d$admin_pre_web1_iwdatebeg)
d$reached <- d$medsrc_campsrcs_inet == 1
d$flag <- d$medsrc_websites_dkrf > 0
d$lib <- d$medsrc_websites_08 == 1 | d$medsrc_websites_10 == 1
d$con <- d$medsrc_websites_03 == 1 | d$medsrc_websites_05 == 1
d$aligned <- ifelse(d$party == "Democrat", d$lib, d$con)
d$opposing <- ifelse(d$party == "Democrat", d$con, d$lib)
other <- sprintf("medsrc_websites_%02d", setdiff(1:15, c(3,5,8,10)))
d$other <- rowSums(d[other] == 1) > 0
stopifnot(all(d$lib == (formatch$libmedia > 0)), all(d$con == (formatch$conmedia > 0)),
          all((d$connection == "Dial-Up") == (d$dem2_inettyp == 1)),
          all(d$party == c("Democrat", "Independent", "Republican")[1 + (d$pid_x >= 4) + (d$pid_x > 4)]))
profile <- lapply(split(d, list(d$group, d$connection)), function(x) {
  data.frame(group = x$group[1], connection = x$connection[1], n = nrow(x),
             earlier = sum(x$profile_before), profile_dialup_yes = sum(x$profile_inet_dialup == 1),
             profile_dialup_no = sum(x$profile_inet_dialup == 0),
             profile_dialup_missing = sum(x$profile_inet_dialup < 0), reached = sum(x$reached),
             zero_news_days = sum(x$prmedia_wkinews == 0))
})
save_csv(do.call(rbind, profile), "profile")
# Compare outcomes within people. A person who selects both sides contributes zero to the net gap.
samples <- list(full = rep(TRUE, nrow(d)), FTF = d$mode == 1, Web = d$mode == 2,
                web_access = d$group == "Web yes", web_no_access = d$group == "Web no",
                reached = d$reached, unflagged = d$reached & !d$flag,
                drop_flags = !d$flag, web_dialup_agreement = d$mode == 2 & d$profile_inet_dialup ==
                  as.integer(d$connection == "Dial-Up"))
contrasts <- function(x, label, party) {
  b <- x$connection == "Broadband"
  counts <- function(z) c(sum(z[b]), sum(z[!b]))
  delta <- function(z, w = rep(1, nrow(x))) {
    weighted.mean(z[b], w[b]) - weighted.mean(z[!b], w[!b])
  }
  net <- as.integer(x$aligned) - as.integer(x$opposing)
  se <- sqrt(var(net[b])/sum(b) + var(net[!b])/sum(!b))
  data.frame(sample = label, party, broadband = sum(b), dialup = sum(!b),
             aligned_b = counts(x$aligned)[1], aligned_d = counts(x$aligned)[2],
             opposing_b = counts(x$opposing)[1], opposing_d = counts(x$opposing)[2],
             aligned = delta(x$aligned), opposing = delta(x$opposing), other = delta(x$other),
             net = delta(net), net_se = se, weighted_net = delta(net, x$weight_full))
}
out <- lapply(names(samples), function(s) {
  do.call(rbind, lapply(c("Democrat", "Republican"), function(p) {
    contrasts(d[samples[[s]] & d$party == p, ], s, p)
  }))
})
save_csv(do.call(rbind, out), "comparisons")

# Use the same bins as Figure 4 and vary which observations can share a matched set.
m <- transform(formatch, interest_following = as.numeric(droplevels(interest_following)),
               income = gtools::quantcut(as.numeric(inc_incgroup_pre), q = 4),
               age = gtools::quantcut(dem_age_r_x, q = 4), race = droplevels(dem_raceeth_x),
               group = factor(d$group), aligned = as.numeric(d$aligned),
               opposing = as.numeric(d$opposing), flag = d$flag)
base <- as.numeric(broadband) - 1 ~ interest_following + income + race + educ + age + gender_respondent_x
specs <- list(pooled = base, party = update(base, . ~ . + pid2),
              profile = update(base, . ~ . + pid2 + group),
              exclude_flags = update(base, . ~ . + pid2 + group))
matched <- lapply(names(specs), function(s) {
  y <- if (s == "exclude_flags") subset(m, !flag) else m
  fit <- MatchIt::matchit(specs[[s]], data = y, method = "cem")
  x <- MatchIt::match_data(fit, data = y)
  do.call(rbind, lapply(c("Democrat","Republican"), function(p) {
    z <- subset(x, pid2 == p)
    b <- z$broadband == "Broadband"
    contrast <- function(v) {
      weighted.mean(v[b], z$weights[b]) - weighted.mean(v[!b], z$weights[!b])
    }
    net <- z$aligned - z$opposing
    model <- lm(net ~ broadband, weights = weights, data = z)
    se <- sqrt(sandwich::vcovCL(model, cluster = droplevels(z$subclass), type = "HC1")[2,2])
    data.frame(spec = s, party = p, broadband = sum(b), dialup = sum(!b),
               aligned = contrast(z$aligned), opposing = contrast(z$opposing),
               net = contrast(net), net_se = se)
  }))
})
save_csv(do.call(rbind, matched), "matching")
