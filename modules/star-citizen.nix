{ lib, ... }:

{
  # Raise required system values to get Star Citizen working
  boot.kernel.sysctl = {
    "vm.max_map_count" = 16777216;
    "fs.file-max" = 524288;
  };

  # Install RSI Launcher
  services.flatpak.remotes = lib.mkOptionDefault [{
    name = "RSILauncher";
    location = "https://mactan-sc.github.io/rsilauncher/RSILauncher.flatpakrepo";
  }];

  services.flatpak.packages = [
    { appId = "io.github.mactan_sc.RSILauncher"; origin = "RSILauncher";  }
  ];

  services.flatpak.overrides = {
    "io.github.mactan_sc.RSILauncher".Context = {
      filesystems =  [
        "/mnt/outsource/exthome/Games/star-citizen/:rw"
      ];
    };
  };
}
