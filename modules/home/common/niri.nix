{
  wayland.windowManager.niri = {
    enable = true;
    settings = {
      prefer-no-csd = [];
      spawn-at-startup = [
        [
          [ "noctalia" ]
	  [ "/home/raptorjesus/flake/scripts/speedrun-auto-hide-bar.sh" "default" ]
        ]
      ];
      workspace = [
        {
	  _args = ["mario-speedrun"];
	  layout.gaps = 0;
	  layout.focus-ring.off = [];
        }
      ];

      window-rule = [
	{
	  geometry-corner-radius = 6;
	  clip-to-geometry = true;
	}

	{
	  match._props.app-id = "org.libresplit.LibreSplit";
	  default-column-width = {
	    proportion = 0.23;
          };
	  open-on-workspace = "mario-speedrun";
	}
      
	{
	  match._props.app-id = "com.github.Rosalie241.RMG";
          default-column-width = {
	    proportion = 0.77;
          };
	  open-on-workspace = "mario-speedrun";
        }
      ]; 

      layout = {
        focus-ring = {
          width = 3;
	  active-gradient._props =
	  {
	    from = "#2AF598";
	    to = "#009EFD";
	    angle = 45;
	  };
        };
      };

      binds = {
        "Mod+T" = {
          spawn = "kitty";
        };

        "Mod+R" = {
          spawn = "fuzzel";
        };

        "Mod+Shift+I".show-hotkey-overlay = [ ];

        "Print" = {
          screenshot = [ ];
          _props.hotkey-overlay-title = "Take screenshot";
        };
        
	"Ctrl+Print" = {
          screenshot-window = [ ];
          _props.hotkey-overlay-title = "Take screenshot of focused window";
        };

       "Ctrl+Shift+Print" = {
          screenshot-screen = [ ];
          _props.hotkey-overlay-title = "Take screenshot of focused display";
        };
        
        "Mod+D".close-window = [ ];
                
        "Alt+Down".focus-window-down = [ ];
                
	"Alt+Up".focus-window-up = [ ];

        "Mod+Tab".toggle-overview = [ ];
        
	"Mod+Shift+Tab".focus-column-right-or-first = [ ];

        "Mod+Up".focus-workspace-up = [ ];
        
	"Mod+Down".focus-workspace-down = [ ];
        
	"Mod+Left".focus-column-left = [ ];
        
	"Mod+Right".focus-column-right = [ ];

        "Mod+Shift+Up".move-window-up-or-to-workspace-up = [ ];
        
	"Mod+Shift+Down".move-window-down-or-to-workspace-down = [ ];
        
	"Mod+Shift+Left".move-column-left-or-to-monitor-left = [ ];
        
	"Mod+Shift+Right".move-column-right-or-to-monitor-right = [ ];

        "Mod+P".toggle-window-floating = [ ];
        
	"Mod+Shift+T".toggle-column-tabbed-display = [ ];
        
	"Mod+F".maximize-column = [ ];
        
	"Mod+Ctrl+Shift+F".toggle-windowed-fullscreen = [ ];
	
	"Mod+Shift+F" = {
          fullscreen-window = [ ];
          _props.hotkey-overlay-title = "Fullscreen Window";
        };
          
	"Mod+Minus".set-column-width = "-10%";
          
	"Mod+Equal".set-column-width = "+10%";
                
	"Mod+Shift+Minus".set-window-height = "-10%";
                
	"Mod+Shift+Equal".set-window-height = "+10%";
                
	"Mod+Shift+O".power-off-monitors = [ ];
                
	"Mod+Shift+E".quit = [ ];
	
	XF86AudioRaiseVolume.spawn-sh = "noctalia msg volume-up";

        XF86AudioLowerVolume.spawn-sh = "noctalia msg volume-down";
   
        XF86AudioMute.spawn-sh = "noctalia msg volume-mute";
        
	XF86MonBrightnessUp.spawn-sh = "noctalia msg brightness-up";
        
	XF86MonBrightnessDown.spawn-sh = "noctalia msg brightness-down";
      };
    }; 
  };
}
