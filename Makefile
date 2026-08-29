apply:
	./bin/blarg --verbose targets/main.bash
.PHONY: apply

lint:
	pre-commit run --all --show-diff-on-failure --color=always
.PHONY: lint
