{
  config,
  pkgs,
  inputs,
  osConfig,
  ...
}:
{
  home.packages = with pkgs; [
    #        thefuck
  ];
  programs.vscode = {
    enable = true;
    # enable = if osConfig.networking.hostName == "saito" then true else false;
    mutableExtensionsDir = true;
    package = pkgs.vscode;
  };
}
