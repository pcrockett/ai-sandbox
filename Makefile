apply:
	./bin/blarg --verbose targets/main.bash
.PHONY: apply

lint:
	pre-commit run --all --show-diff-on-failure --color=always
.PHONY: lint

run-target:
	@./bin/blarg --verbose "targets/$(shell cd targets && fzf)"
.PHONY: run-target
