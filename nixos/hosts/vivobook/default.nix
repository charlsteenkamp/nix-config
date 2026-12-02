{ self, inputs, ...}: {

	flake.nixosConfigurations.vivobook = inputs.nixpkgs.lib.nixosSystem {
		modules = [
			self.nixosModules.vivobookConfiguration
		];
	};

}
