# rs/xid で ID を生成する自作 CLI
#
# 依存更新手順:
#   1. go get -u ./... && go mod tidy
#   2. vendorHash = lib.fakeHash; にして nix build する
#   3. エラーに出た got: の hash で置き換える
{
  lib,
  buildGoModule,
}:

buildGoModule {
  pname = "xidgen";
  version = "0.1.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./go.mod
      ./go.sum
      (lib.fileset.fileFilter (f: f.hasExt "go") ./.)
    ];
  };

  vendorHash = "sha256-yABaBCCAkzq77ujWNjwIhr8SbHR1HXhA4A2A9sByJ04=";

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "Print a new globally unique ID (rs/xid)";
    mainProgram = "xidgen";
  };
}
