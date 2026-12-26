CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4695-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4695 demo
grafico:
	./bin/ara4695 grafico assets/grafico.svg
serve:
	./bin/ara4695 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4695 demo
	./bin/ara4695 grafico /tmp/ara4695-grafico.svg
	diff assets/grafico.svg /tmp/ara4695-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4695-bin
clean:
	rm -f bin/ara4695-bin
