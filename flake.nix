{
  description = "go-arch-metrics の CLI (packages) と開発環境 (devShells)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Go を脆弱性の修正版へ差し替える関数。差し替える版と sha256 は gh-manage に書いてある
    patch-go.url = "github:usadamasa/gh-manage?dir=nix/patch-go";
  };

  outputs =
    {
      self,
      nixpkgs,
      patch-go,
      ...
    }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # 渡した Go が修正版より古い間は go.dev の配布バイナリに差し替わり、追いつけば渡した Go がそのまま使われる
      inherit (patch-go.lib) patchGo;
      devGo = pkgs: patchGo pkgs pkgs.go_1_27;
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          # vulncheck は自分をビルドした Go より新しい go 行のモジュールを測れない
          # (package requires newer Go version)。pkgs.go は一つ前の系列に留まるので go_latest でビルドする。
          # 利用側が nixpkgs を follows させれば、利用側の nixpkgs の go_latest でビルドされる。
          # go_latest が修正版より古い間は devShell と同じ差し替えを当てる
          buildGoModule = pkgs.buildGoModule.override { go = patchGo pkgs pkgs.go_latest; };
        in
        {
          default = buildGoModule {
            pname = "go-arch-metrics";
            # 版の実体は plugin.json (tagpr が上げる)
            version = (builtins.fromJSON (builtins.readFile ./.claude-plugin/plugin.json)).version;
            src = self;
            # go.mod / go.sum を変えたら付け直す。CI の nix build が hash mismatch の got: で正しい値を出す
            vendorHash = "sha256-zYBF35ZOV1Afj7qk4uIyIf6cMBUZPxJ+J/cd9YrBT5I=";
            subPackages = [
              "cmd/analyze-arch-lint"
              "cmd/analyze-modularity"
              "cmd/arch-baseline"
              "cmd/vulncheck"
            ];
            # テストはこのリポジトリの CI (go test) が持つ。利用側がこの package を参照しても
            # binary cache が無いので手元でビルドされ、checkPhase も利用側で走る。Linux の build sandbox は
            # ネットワークも git も無く、TestVulncheck と analyze-modularity の git を使うテストが落ちる
            doCheck = false;
            # 実行時に呼ぶ go や lint ツールは利用側の PATH のものを使う。go を包むと、対象プロジェクトの
            # go.mod とは別の版で go list が走るので包まない
            meta = {
              description = "Go アーキテクチャメトリクスの CLI";
              homepage = "https://github.com/usadamasa/go-arch-metrics";
              license = pkgs.lib.licenses.mit;
            };
          };
        }
      );

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShellNoCC {
          # この plugin の CLI はこのリポジトリ自身のソースを go run するので含めない
          packages =
            [
              # go.mod の go 行と同じバージョン。ずれたら GOTOOLCHAIN=local で即座に失敗させる
              (devGo pkgs)
            ]
            ++ (with pkgs; [
              go-task
              golangci-lint
              go-arch-lint
              gosec
              shellcheck
            ]);
          env.GOTOOLCHAIN = "local";
        };
      });
    };
}
