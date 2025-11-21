{
  rustPlatform,
}:
rustPlatform.buildRustPackage rec {
  pname = "test-rust-crate";
  version = "0.1.0";

  src = ./.;

  cargoLock = ./Cargo.lock;

  buildInputs = [ ];

  meta = with rustPlatform.lib; {
    description = "A sample Rust project packaged with Nix";
    license = licenses.mit;
  };
}
