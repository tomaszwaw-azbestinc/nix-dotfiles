{
	description = "kurwa NixOS";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-26.05";
		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.2.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, lanzaboote, ...}: {
		nixosConfigurations.MarcinAzbest = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [ 
			./ensure-pcr.nix
			./configuration.nix
			lanzaboote.nixosModules.lanzaboote
			home-manager.nixosModules.home-manager
			{
				home-manager = {
					useGlobalPkgs = true;
					useUserPackages = true;
					users.tomaszw = import ./home.nix;
					backupFileExtension = "backup";
				};
			}
		];
	};
};

}
