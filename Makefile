CARGO ?= cargo
INSTALL_DIR ?= $(HOME)/.local/bin
BIN := target/release/herdr

.PHONY: build install

build:
	$(CARGO) build --release --locked

install: build
	install -D -m 755 $(BIN) $(INSTALL_DIR)/herdr
