{ config, pkgs, inputs, system, ... }:

{
  home.username = "sahil";
  home.homeDirectory = "/home/sahil";

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
	  htop
		  neofetch
		vesktop
  inputs.zen-browser.packages."${system}".default
  inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default
	  waybar
	  rofi-wayland
	  mako
	  libnotify
	  alacritty
	  zoxide
	  font-awesome
	  swww
	  grim
	  blueman
	  pavucontrol
	  keyd
	  gcc
	  glibc
	  glibc.dev
	  gnumake
	  binutils
	  gdb
	  cmake
	  zlib
	  zlib.dev
	  expat
	  expat.dev
	  pkg-config
	  atuin
	  eza
	  tmux
	  tmuxifier
	  fzf
	  p7zip
	  killall
	  swaylock-effects
	  wlogout
	  exiftool
	  rustup
	  slack
	  bitwarden
	  hyprshot
	  cliphist
	  xdg-utils
	  spotify
	  (vscode-with-extensions.override {
	   vscodeExtensions = with vscode-extensions; [
	   vscode-extensions.vadimcn.vscode-lldb
	   vscode-extensions.sainnhe.gruvbox-material
	   vscode-extensions.github.copilot
	   vscode-extensions.github.copilot-chat
	   vscode-extensions.rust-lang.rust-analyzer
	   vscode-extensions.vscodevim.vim
	   ];
	   })
	  starship
	  unzip
	  go
	  nodejs
	  ripgrep
	  libclang
	  gh
	  tree
	  bat
	  obsidian
	gnome-power-manager
        systemd
        seatd
	  brightnessctl
	  linuxKernel.packages.linux_zen.perf
	    opencv4
docker
podman
	  ];
	  

programs.obs-studio = {
	    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
    ];
  };
programs.neovim.enable=true;
  programs.git = {
    enable = true;
    userName = "sahil46y";
    userEmail = "sahil.y@aftershoot.com";
    extraConfig = {
        credential.helper = "cache";
        init.defaultBranch = "main";
    };
  };

  home.stateVersion = "23.11";

  # Let home Manager install and manage itself.
  programs.home-manager.enable = true;

   home.sessionVariables = {
    PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
    LIBCLANG_PATH="${pkgs.llvmPackages.libclang.lib}/lib";
    CPLUS_INCLUDE_PATH = "${pkgs.llvmPackages.libcxx.dev}/include/c++/v1";
    C_INCLUDE_PATH = "${pkgs.glibc.dev}/include";
  };

}

