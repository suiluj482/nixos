{ inputs, homeContext, paths, ... }:
{
  nixpkgs.overlays = [ inputs.huffi.overlays.default ];
}
//
homeContext ({ config, inputs, ...}: {

  imports = [ inputs.huffi.homeManagerModules.huffi ];

  programs.huffi = {
    enable = true;
    settings = {
      engine.provider.builtin = {
        actions.extra.entries = [
          {
            title = "reboot windows";
            terminal_exec = [ "rebootWin" ];
            keywords = [ "nixos" ];
            icon = "utilities-terminal";
          }
          {
            title = "zmk";
            terminal_exec = [ "zmk" ];
            keywords = [ "keyboard" ];
            icon = "utilities-terminal";
          }
          {
            title = "nix config";
            terminal_exec = [ "nixos" "open" ];
            keywords = [ "nixos" ];
            icon = "utilities-terminal";
          }
          {
            title = "rebuild";
            terminal_exec = [ "nixos" "rebuild" ];
            keywords = [ "nixos" ];
            icon = "utilities-terminal";
          }
          {
            title = "update";
            terminal_exec = [ "nixos" "update" ];
            keywords = [ "nixos" ];
            icon = "utilities-terminal";
          }
          {
            title = "shutdown";
            terminal_exec = [ "nixos" "shutdown" ];
            keywords = [ "nixos" ];
            icon = "utilities-terminal";
          }
        ];
        files.extra.openers = [
          {
            command = ["codium"];
            targets = ["inode/directory"];
            icon = "vscodium";
          }
          {
            command = ["nautilus"];
            targets = ["inode/directory"];
            icon = "org.gnome.Nautilus";
          }
        ];
        home-assistant.extra = {
          token_file = paths.data + "/secrets/home-assistant-token";
          url = "https://home.jschuchert.de";
        };
      };
    };
  };
})