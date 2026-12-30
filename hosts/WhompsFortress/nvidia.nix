{
  hardware.nvidia.modesetting.enable = true;                                                   
  services.xserver.videoDrivers = [ "nvidia" ];                                                
  hardware.nvidia.open = false;  # see the note above                                          
  hardware.nvidia.prime = {                                                                    
    sync.enable = true;                                                                        
    intelBusId = "PCI:1@0:2:0";                                                               
    nvidiaBusId = "PCI:0@0:0:0";                                                               
  };    
}
