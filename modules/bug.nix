{ denTest, ... }:
{
  flake.tests.bogus = {

    test-something = denTest (
      {
        den,
        lib,
        igloo, # igloo = nixosConfigurations.igloo.config
        ...
      }:
      {
        den.hosts.x86_64-linux.igloo.users.tux = { };

        den.aspects.test.nixos = { };

        den.aspects.effect = {
          homeManager = {host, ...}: {
            home.username = if host.hasAspect den.aspects.test then lib.mkForce "right" else lib.mkForce "wrong";
          };
        };

        den.aspects.igloo = {
          provides.to-users.includes = [
            den.aspects.test
            den.aspects.effect
          ];
        };

        expr = igloo.home-manager.users.tux.home.username;
        expected = "right";
      }
    );

  };

}
