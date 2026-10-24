apply:
	@PATH="./bin:$(PATH)" blarg --verbose targets/main.bash
.PHONY: apply

lint:
	pre-commit run --all --show-diff-on-failure --color=always
.PHONY: lint

run-target:
	@PATH="./bin:$(PATH)" blarg --verbose "targets/$(shell cd targets && fzf)"
.PHONY: run-target

update-blarg:
	@curl --proto '=https' --tlsv1.3 \
		--silent \
		--show-error \
		--fail \
		--location "https://github.com/pcrockett/blarg/raw/refs/heads/main/blarg" \
		> bin/blarg.tmp
	@chmod +x bin/blarg.tmp
	@mv bin/blarg.tmp bin/blarg
.PHONY: update-blarg
