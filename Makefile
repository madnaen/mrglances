PREFIX ?= $(HOME)/.local/bin

.PHONY: all check test install clean

all: mrglances

mrglances: src/main.mr
	mora build --native src/main.mr --output mrglances

check:
	mora check src/main.mr

test: all
	sh tests/smoke.sh

install: all
	mkdir -p $(PREFIX)
	cp mrglances $(PREFIX)/mrglances
	@echo "Installed mrglances to $(PREFIX)"

clean:
	rm -f mrglances
