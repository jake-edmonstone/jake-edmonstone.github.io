SHELL := /bin/bash
PORT ?= 8000
HTML_LIMIT := 14336

.PHONY: build check serve

build:
	python3 build.py
	cp -R documents images robots.txt sitemap.xml _site/

check: build
	@set -eo pipefail; \
	size=$$(gzip -9nc _site/index.html | wc -c); \
	printf 'Compressed HTML: %d bytes (limit: < %d)\n' "$$size" "$(HTML_LIMIT)"; \
	if (( size >= $(HTML_LIMIT) )); then \
		echo 'Page exceeds the compressed HTML budget.' >&2; \
		exit 1; \
	fi

serve:
	python3 serve.py $(PORT)
