apply:
	@PATH="./bin:$(PATH)" blarg --verbose targets/main.bash
.PHONY: apply

apply-ssh:
	@test -n "$(SSH_TARGET)" || { echo "Set SSH_TARGET, e.g. make apply-ssh SSH_TARGET=user@box" >&2; exit 2; }
	@PATH="./bin:$(PATH)" blarg --verbose --ssh "$(SSH_TARGET)" targets/main.bash
.PHONY: apply-ssh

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
