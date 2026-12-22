.PHONY: check
check:
	shasum -a 256 -c analysis/SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	Rscript analysis/audit.R
	Rscript analysis/field.R
	Rscript analysis/verify.R
	pdftotext -layout data/anes_timeseries_cdf_codebook_var_20260205.pdf data/book
	Rscript --vanilla -e 'source("analysis/screen.R"); source("analysis/consistency.R")'
	Rscript --vanilla analysis/influence.R

.PHONY: sources surveys extended
sources:
	shasum -a 256 -c analysis/STUDY_SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	pdftotext -layout data/anes_timeseries_cdf_codebook_var_20260205.pdf data/book
	mkdir -p data/studies
	tar -xzf data/anesr.tar.gz --strip-components 2 -C data/studies --include '*/data/timeseries_????.rda'
	Rscript --vanilla analysis/sources.R

surveys: sources
	Rscript --vanilla analysis/surveys.R
	Rscript --vanilla analysis/followup.R
	Rscript --vanilla analysis/reports.R
	Rscript --vanilla analysis/test_extended.R

extended: check surveys
	$(MAKE) changes

.PHONY: fetch-studies
fetch-studies:
	mkdir -p data/studies
	curl -fsSL https://codeload.github.com/jamesmartherus/anesr/tar.gz/21a6c66b1467c73d994700ae14ba72fb7d9c11cb -o data/anesr.tar.gz
	curl -fsSL https://raw.githubusercontent.com/mattreyes13/ANES2024/ad4ee3d2a6dda9058b45e902093e3908df4d16ee/anes_timeseries_2024_csv_20250808.csv -o data/studies/2024.csv
	head -2 analysis/STUDY_SHA256SUMS | shasum -a 256 -c -

.PHONY: changes fetch-fec
fetch-fec:
	mkdir -p data
	curl -fsSL https://www.fec.gov/resources/cms-content/documents/federalelections2016.xlsx -o data/fec2016.xlsx
	shasum -a 256 -c analysis/FEC_SHA256SUMS

changes:
	shasum -a 256 -c analysis/FEC_SHA256SUMS
	shasum -a 256 -c analysis/STUDY_SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	mkdir -p data/studies
	tar -xzf data/anesr.tar.gz --strip-components 2 -C data/studies --include '*/data/timeseries_2016.rda'
	Rscript --vanilla analysis/scan_changes.R
	Rscript --vanilla analysis/test_changes.R
	Rscript --vanilla analysis/house.R

.PHONY: catalog
catalog:
	@set -e; for dir in ANES/[0-9]*/ GSS/[0-9]*/ Pew/[0-9]*/; do \
		test -s "$$dir/README.md"; grep -Fq "($$dir)" README.md; \
		grep -Fq "($${dir#*/})" "$${dir%%/*}/README.md"; \
		echo "$$dir"; Rscript --vanilla "$$dir/check.R"; \
	done

.PHONY: fetch-gss gss anes-studies
fetch-gss:
	@mkdir -p data/gss
	@set -e; while read -r url; do \
		name=$${url##*/}; year=$${name%_stata.zip}; \
		if [ "$$year" = GSS ]; then year=cumulative; fi; \
		curl -fsSL "$$url" -o "data/gss/$$year.zip.part"; \
		unzip -tq "data/gss/$$year.zip.part"; \
		mv "data/gss/$$year.zip.part" "data/gss/$$year.zip"; \
	done < GSS/studies/urls.txt
	shasum -a 256 -c GSS/studies/SHA256SUMS

gss:
	shasum -a 256 -c GSS/studies/SHA256SUMS
	unzip -joq data/gss/cumulative.zip '*.dta' -d data/gss
	Rscript --vanilla GSS/studies/scan.R
	Rscript --vanilla GSS/studies/report.R
	Rscript --vanilla GSS/studies/followup.R
	Rscript --vanilla GSS/studies/compare.R
	Rscript --vanilla GSS/studies/test.R

anes-studies:
	head -2 analysis/STUDY_SHA256SUMS | shasum -a 256 -c -
	tar -xzf data/anesr.tar.gz --strip-components 2 -C data/studies --include '*/data/timeseries_????.rda'
	Rscript --vanilla ANES/studies/scan.R
	Rscript --vanilla ANES/studies/report.R
	Rscript --vanilla ANES/024-trust-codes/check.R
	Rscript --vanilla ANES/025-interview-reactions/check.R

.PHONY: pew
pew:
	Rscript --vanilla Pew/studies/scan.R
	Rscript --vanilla Pew/003-households/rebuild.R
	Rscript --vanilla Pew/004-india/rebuild.R
	Rscript --vanilla Pew/studies/test.R

.PHONY: press coverage
press:
	Rscript --vanilla GSS/005-sexfreq/rebuild.R
	Rscript --vanilla analysis/press/rebuild.R
	Rscript --vanilla GSS/005-sexfreq/check.R
	Rscript --vanilla analysis/press/check.R

coverage:
	Rscript --vanilla analysis/coverage.R
