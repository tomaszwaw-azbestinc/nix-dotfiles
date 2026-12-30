{
	description = "kurwa NixOS";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-26.11";
		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.2.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, lanzaboote, ...}:
	let
		system = "x86_64-linux";
		overlay = final: prev: {
			Biyori = final.callPackage ./Biyori.nix { };
		};
		pkgs = nixpkgs.legacyPackages.${system}.extend overlay;
	in
	{
		packages.${system}.Biyori = pkgs.Biyori;
		nixosConfigurations.MarcinAzbest = nixpkgs.lib.nixosSystem {
			inherit system;
			modules = [
			{ nixpkgs.overlays = [ overlay ]; }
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
