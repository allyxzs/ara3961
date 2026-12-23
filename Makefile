CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3961-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3961 demo
grafico:
	./bin/ara3961 grafico assets/grafico.svg
serve:
	./bin/ara3961 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3961 demo
	./bin/ara3961 grafico /tmp/ara3961-grafico.svg
	diff assets/grafico.svg /tmp/ara3961-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3961-bin
clean:
	rm -f bin/ara3961-bin
