CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5047-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5047 demo
grafico:
	./bin/ara5047 grafico assets/grafico.svg
serve:
	./bin/ara5047 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5047 demo
	./bin/ara5047 grafico /tmp/ara5047-grafico.svg
	diff assets/grafico.svg /tmp/ara5047-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5047-bin
clean:
	rm -f bin/ara5047-bin
