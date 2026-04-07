BINARY_NAME=scry-scraper
INSTALL_DIR=$(HOME)/.local/bin
SCRY_DIR=$(HOME)/.local/share/scry
SCRY_DATA_DIR=$(SCRY_DIR)/data

.PHONY: all install clean uninstall purge

all: install

install:
	@echo "installing to $(INSTALL_DIR)..."
	@mkdir -p $(INSTALL_DIR)
	@mkdir -p $(SCRY_DATA_DIR)
	@UV_TOOL_BIN_DIR=$(INSTALL_DIR) uv tool install . --force
	@echo "scry-scraper installed successfully!"

install-dev:
	@echo "installing to $(INSTALL_DIR)..."
	@mkdir -p $(INSTALL_DIR)
	@mkdir -p $(SCRY_DATA_DIR)
	@UV_TOOL_BIN_DIR=$(INSTALL_DIR) uv tool install --editable . --force
	@echo "scry-scraper (dev) installed successfully!"

uninstall:
	@echo "removing $(BINARY_NAME)..."
	@uv tool uninstall scryscraper
	@echo "scry removed!"

clean:
	@echo "cleaning build directory..."
	@rm -rf scraper/build/ scraper/*.egg-info/
	@echo "all build directory cleaned!"

purge: uninstall
	@echo "removing all downloaded data..."
	@rm -rf $(SCRY_DATA_DIR)
	@echo "scry-scraper data completely wiped."
