{ inputs, ... }:
{
  environment.systemPackages = [ inputs.cordial.packages.x86_64-linux.default ];
}
