.PHONY: help open status push

help:
	@echo "Targets:"
	@echo "  make open    - Open Tang Nano Gowin project file"
	@echo "  make status  - Show concise git status"
	@echo "  make push    - Commit all changes and push (set MSG='your message')"

open:
	open tang-nano-vhdl/tang-nano-vhdl.gprj

status:
	git status -sb

push:
	@if [ -z "$(MSG)" ]; then \
		echo "Usage: make push MSG='your commit message'"; \
		exit 1; \
	fi
	git add -A
	git commit -m "$(MSG)"
	git push
