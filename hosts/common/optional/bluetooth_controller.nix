{

  boot.extraModprobeConfig = ''                                                                
  options bluetooth disable_ertm=1                                                             
  '';                               

  services.udev.extraRules = ''                                                                
    # Nintendo Switch Pro Controller over Bluetooth                                            
    KERNEL=="hidraw*", KERNELS=="*057E:2009*", MODE="0666", TAG+="uaccess"                     
  '';                             

  hardware = {
    steam-hardware.enable = true;
    bluetooth = {                                                                       
      enable = true;
      powerOnBoot = true;
      input = {
        General = {
	  ClassicBondedOnly = false;
	};
      };
      settings = {
        General = {
          # Shows battery charge of connected devices on supported
          Experimental = true;
        };
      };                                                                                       
    };                                                                                         
  };
  boot.kernelModules = [         
        "hid_nintendo" # Nintendo Switch Pro Controller and Joy-Cons support   
  ];   
}
