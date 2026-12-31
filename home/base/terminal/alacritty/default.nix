{ lib, pkgs-unstable, ... }:
let
  # Zellij に移動キーを渡しつつ、英語入力に切り替える
  englishOnMove =
    lib.concatMapStringsSep "\n"
      (key: ''
        [[keyboard.bindings]]
        key = "${key}"
        mods = "Alt"
        command = { program = "fcitx5-remote", args = ["-s", "keyboard-us"] }

        [[keyboard.bindings]]
        key = "${key}"
        mods = "Alt"
        action = "ReceiveChar"
      '')
      [
        "ArrowUp"
        "ArrowDown"
        "ArrowLeft"
        "ArrowRight"
      ];
in

{
  programs.alacritty = {
    enable = true;
    # wayland だと window.decorations = None を指定しても
    # title bar が隠せないので、x11 を指定する
    # package = pkgs.alacritty.overrideAttrs (oldAttrs: {
    #   postInstall = ''
    #     ${oldAttrs.postInstall or ""}
    #     wrapProgram $out/bin/alacritty --set WINIT_UNIX_BACKEND x11 --set
    #   '';
    # });
    package = pkgs-unstable.alacritty-graphics;
  };

  xdg.configFile."alacritty/alacritty.toml".text =
    builtins.readFile ./alacritty.toml
    + lib.optionalString pkgs-unstable.stdenv.hostPlatform.isLinux ("\n" + englishOnMove);
}
