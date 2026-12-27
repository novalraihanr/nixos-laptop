{ inputs, ... }:
let
  stylesheets."toolkit.legacyUserProfileCustomizations.stylesheets" = true;
in
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.librewolf = {
    enable = true;
    profiles.default = {
      path = "keqztcs8.default";
      settings = stylesheets;
      userChrome = builtins.readFile ./browsers.css;
    };
  };

  programs.zen-browser = {
    enable = true;
    # setAsDefaultBrowser = true;
    profiles.default = {
      path = "vx75hbi9.Default Profile";
      settings = stylesheets;
      userChrome = builtins.readFile ./browsers.css;
    };
  };
}
