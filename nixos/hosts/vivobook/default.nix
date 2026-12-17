{ self, inputs, ...}: {

	flake.nixosConfigurations.vivobook = inputs.nixpkgs.lib.nixosSystem {
		modules = [
			self.nixosModules.vivobookDisko
			self.nixosModules.vivobookPreservation
			self.nixosModules.vivobookConfiguration
		];
	};

}
