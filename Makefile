.PHONY: check
check:
	shasum -a 256 -c SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	Rscript audit.R
	Rscript field.R
	Rscript verify.R
	pdftotext -layout data/anes_timeseries_cdf_codebook_var_20260205.pdf data/book
	Rscript --vanilla -e 'source("screen.R"); source("consistency.R")'
	Rscript --vanilla influence.R

.PHONY: sources surveys extended
sources:
	shasum -a 256 -c STUDY_SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	pdftotext -layout data/anes_timeseries_cdf_codebook_var_20260205.pdf data/book
	mkdir -p data/studies
	tar -xzf data/anesr.tar.gz --strip-components 2 -C data/studies --include '*/data/timeseries_????.rda'
	Rscript --vanilla sources.R

surveys: sources
	Rscript --vanilla surveys.R
	Rscript --vanilla followup.R
	Rscript --vanilla reports.R
	Rscript --vanilla test_extended.R

extended: check surveys
	$(MAKE) changes

.PHONY: fetch-studies
fetch-studies:
	mkdir -p data/studies
	curl -fsSL https://codeload.github.com/jamesmartherus/anesr/tar.gz/21a6c66b1467c73d994700ae14ba72fb7d9c11cb -o data/anesr.tar.gz
	curl -fsSL https://raw.githubusercontent.com/mattreyes13/ANES2024/ad4ee3d2a6dda9058b45e902093e3908df4d16ee/anes_timeseries_2024_csv_20250808.csv -o data/studies/2024.csv
	head -2 STUDY_SHA256SUMS | shasum -a 256 -c -

.PHONY: changes fetch-fec
fetch-fec:
	mkdir -p data
	curl -fsSL https://www.fec.gov/resources/cms-content/documents/federalelections2016.xlsx -o data/fec2016.xlsx
	shasum -a 256 -c FEC_SHA256SUMS

changes:
	shasum -a 256 -c FEC_SHA256SUMS
	shasum -a 256 -c STUDY_SHA256SUMS
	unzip -oq data/anes_timeseries_cdf_stata_20260205.zip "*.pdf" -d data
	mkdir -p data/studies
	tar -xzf data/anesr.tar.gz --strip-components 2 -C data/studies --include '*/data/timeseries_2016.rda'
	Rscript --vanilla scan_changes.R
	Rscript --vanilla test_changes.R
	Rscript --vanilla house.R

.PHONY: catalog
catalog:
	@set -e; for dir in cases/[0-9]*/; do \
		test -s "$$dir/README.md"; \
		grep -Fq "($${dir#cases/})" cases/README.md; \
		echo "$$dir"; Rscript --vanilla "$$dir/check.R"; \
	done
