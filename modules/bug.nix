{ denTest, ... }:
{
  flake.tests.bogus = {

    test-something = denTest (
      {
        den,
        igloo, # igloo = nixosConfigurations.igloo.config
        ...
      }:
      let inherit (den.lib) policy; in
      {
        den.hosts.x86_64-linux.iceberg.users.tux = { };
        den.hosts.x86_64-linux.igloo.users.tux = { };

        den.aspects.test.nixos = { };

        den.aspects.iceberg.includes = [
          den.aspects.test
        ];

        den.aspects.igloo.includes = [
          (policy.when ({host, ...}: host.hasAspect den.aspects.test) {
            nixos.networking.hostName = "wrong";
          })
        ];

        expr = igloo.networking.hostName;
        expected = "nixos";
      }
    );

  };

  flake.tests.working = {

    test-something = denTest (
      {
        den,
        iceberg, # igloo = nixosConfigurations.igloo.config
        ...
      }:
      let inherit (den.lib) policy; in
      {
        den.hosts.x86_64-linux.iceberg.users.tux = { };
        den.hosts.x86_64-linux.igloo.users.tux = { };

        den.aspects.test.nixos = { };

        den.aspects.iceberg.includes = [
          (policy.when ({host, ...}: host.hasAspect den.aspects.test) {
            nixos.networking.hostName = "wrong";
          })
        ];

        den.aspects.igloo.includes = [
          den.aspects.test
        ];

        expr = iceberg.networking.hostName;
        expected = "nixos";
      }
    );

  };
}
