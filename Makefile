.PHONY: check
check:
	shasum -a 256 -c SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip -d data
	Rscript audit.R
	Rscript field.R
	Rscript verify.R
	pdftotext -layout data/anes_timeseries_cdf_codebook_var_20260205.pdf data/book
	Rscript --vanilla -e 'source("screen.R"); source("consistency.R")'
	Rscript --vanilla influence.R
