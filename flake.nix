{

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

		wrappers.url = "github:Lassulus/wrappers";
    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
		niri-flake.url = "github:sodiboo/niri-flake";

		disko.url = "github:nix-community/disko";
		disko.inputs.nixpkgs.follows = "nixpkgs";

		preservation.url = "github:nix-community/preservation";

		sops-nix = {
			url = "github:mic92/sops-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		my-secrets = {
			url = "git+ssh://git@github.com/charlsteenkamp/nix-secrets.git";
			flake = false;
		};

		luciole.url = "github:noctalia-dev/luciole";

		spotifast = {
			url = "github:crmne/spotifast";
			inputs.nixpkgs.follows = "nixpkgs";
		};
  };

  outputs = inputs: let
		inherit (inputs.nixpkgs) lib;
		inherit (lib.fileset) toList fileFilter;

		isNixModule = file:
			file.hasExt "nix" &&
			file.name != "flake.nix" &&
			!lib.hasPrefix "_" file.name;

		importTree = path: toList (fileFilter isNixModule path);

		mkFlake = inputs.flake-parts.lib.mkFlake { inherit inputs; };
	in
		mkFlake { imports = importTree ./.; };

}
