{ denTest, ... }:
{
  flake.tests.bogus = {

    test-something = denTest (
      {
        den,
        igloo, # igloo = nixosConfigurations.igloo.config
        ...
      }:
      {
        den.hosts.x86_64-linux.iceberg.users.tux = { };
        den.hosts.x86_64-linux.igloo.users.tux = { };

        den.aspects.test.nixos = {
            networking.hostName = "right";
        };

        den.aspects.iceberg.excludes = [
          den.aspects.test
        ];

        den.aspects.igloo.includes = [
          den.aspects.test
        ];

        expr = igloo.networking.hostName;
        expected = "right";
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
      {
        den.hosts.x86_64-linux.iceberg.users.tux = { };
        den.hosts.x86_64-linux.igloo.users.tux = { };

        den.aspects.test.nixos = {
            networking.hostName = "right";
        };

        den.aspects.iceberg.includes = [
          den.aspects.test
        ];

        den.aspects.igloo.excludes = [
          den.aspects.test
        ];

        expr = iceberg.networking.hostName;
        expected = "right";
      }
    );

  };
}
