# Haven accepts raw Stata bytes. Keep the 609 MB extract off disk.
cdf_bytes <- function() {
  zip <- Sys.glob("data/*cdf*stata*.zip")
  stopifnot(length(zip) == 1)
  entry <- subset(unzip(zip, list = TRUE), endsWith(Name, ".dta"))
  stopifnot(nrow(entry) == 1)
  stream <- unz(zip, entry$Name, open = "rb")
  on.exit(close(stream))
  bytes <- readBin(stream, "raw", n = entry$Length)
  stopifnot(length(bytes) == entry$Length)
  bytes
}
