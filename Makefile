WSL := $(findstring WSL, $(shell uname -r))

install-bin:
	sudo apt update
	sudo apt install -y \
		git \
		unzip
	mkdir -p ~/.local/bin || true
	ln -sf `pwd`/.local/bin/* ~/.local/bin/
	curl -fsSL https://mise.run | sh
	~/.local/bin/mise use -g \
		neovim@latest \
		fzf@latest \
		jq@latest \
		ripgrep@latest \
		go@latest \
		python@latest \
		node@lts \
		npm:diff-so-fancy@latest \
		rtk@latest

install-bash:
	ln -sf `pwd`/.bashrc ~/.bashrc
	echo "source ~/.bashrc" > ~/.bash_profile
	exec bash

install-git:
	ln -sf `pwd`/.gitconfig ~/.gitconfig

install-ssh:
	ln -sf `pwd`/.ssh/config ~/.ssh/config

install-top:
	ln -sf `pwd`/.toprc ~/.toprc

install-nvim:
ifeq ("$(wildcard ~/.config/nvim)", "")
	mkdir -p ~/.config/nvim/lua
endif
	ln -sf `pwd`/.config/nvim/init.lua ~/.config/nvim/init.lua
	ln -sf `pwd`/.config/nvim/lua/plugins ~/.config/nvim/lua/

install-vscode:
ifneq ("$(WSL)", "WSL")
	ln -sf `pwd`/.config/Code/User/* ~/.config/Code/User/
else
	powershell.exe -Command "Start-Process PowerShell -Verb RunAs -ArgumentList 'New-Item -ItemType SymbolicLink -Path \$$env:APPDATA\Code\User\settings.json -Target \\\\wsl$$\Ubuntu/`pwd`/.config/Code/User/settings.json'"
	powershell.exe -Command "Start-Process PowerShell -Verb RunAs -ArgumentList 'New-Item -ItemType SymbolicLink -Path \$$env:APPDATA\Code\User\keybindings.json -Target \\\\wsl$$\Ubuntu/`pwd`/.config/Code/User/keybindings.json'"
endif

install: \
	install-bin \
	install-git \
	install-ssh \
	install-top \
	install-nvim \
	install-bash
