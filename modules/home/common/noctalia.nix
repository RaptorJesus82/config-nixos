{
  programs.noctalia = {
    enable = true;
    settings = {
      idle = {
        pre_action_fade_seconds = 2.0;
	behavior = {
	  screen-off = {
	    enabled = true;
	    timeout = 120;
	    action = "screen_off";
          };
        };
      };

      shell = {
        lang = "fr-FR";
	external_ip_enabled = true;
	screen_time_enabled = true;
	screen_time_colorize_icons = true;
      };

      bar = {
        default.auto_hide_reserve_space = true;
      };
    };
  };
}
