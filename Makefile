TW := ./tailwindcss
IN := src/input.css
OUT := dist/output.css

.PHONY: build watch serve clean

build: $(TW)
	$(TW) -i $(IN) -o $(OUT) --minify

watch: $(TW)
	$(TW) -i $(IN) -o $(OUT) --watch

serve:
	python3 -m http.server 8000

clean:
	rm -rf dist/
