TMUX_DIR   ?= $(HOME)/.config/tmux
BACKUP_DIR ?= $(HOME)/.tmux/backups
CONF       := tmux.conf
DEST       := $(TMUX_DIR)/tmux.conf
BACKUP     := $(BACKUP_DIR)/tmux.conf.$(shell date +%Y%m%d-%H%M%S).bak
TPM_DIR    ?= $(HOME)/.tmux/plugins/tpm

.PHONY: install backup reload

install: backup
	mkdir -p $(TMUX_DIR)
	@if [ "$(abspath $(CONF))" != "$(abspath $(DEST))" ]; then \
		install -m 644 $(CONF) $(DEST); \
	else \
		echo "$(DEST) is already this repo, nothing to copy"; \
	fi
	@if [ ! -d "$(TPM_DIR)" ]; then \
		git clone --depth 1 https://github.com/tmux-plugins/tpm $(TPM_DIR); \
	fi
	@echo "Installed $(DEST). Start tmux and press <C-b> I to install plugins."

backup:
	@if [ -f "$(DEST)" ] && ! cmp -s "$(CONF)" "$(DEST)"; then \
		mkdir -p $(BACKUP_DIR); \
		cp "$(DEST)" "$(BACKUP)"; \
		echo "Backed up existing config to $(BACKUP)"; \
	else \
		echo "No existing config to back up"; \
	fi

reload:
	tmux source-file $(DEST)
