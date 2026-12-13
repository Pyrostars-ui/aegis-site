
.PHONY: setup-hooks

setup-hooks:
	git config --local core.hooksPath .githooks
	chmod +x .githooks/pre-commit
