{pkgs, ...}: {
  environment.systemPackages = [
    pkgs.mistral-rs.override
    {
      acceleration = "cuda";
      cudaCapability = "8.9";
    }
    # pkgs.mistral-rs
  ];
}
