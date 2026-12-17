{ self, inputs, ... }: {

	perSystem = { pkgs, ... }: {
		packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
			inherit pkgs;
			settings = (builtins.fromTOML (builtins.readFile ./noctalia-config.toml));
		};
	};

}
