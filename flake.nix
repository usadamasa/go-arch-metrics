{
  description = "go-arch-metrics の CLI (packages) と開発環境 (devShells)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # nixos-unstable の go_1_27 は 1.27.4 以前で、1.27.5 で修正された net/http と encoding/json の脆弱性
      # (GO-2026-7038、GO-2026-7049、GO-2026-7051、GO-2026-7052) が残る。
      # 渡した Go が 1.27.5 より古いときだけ go.dev の配布バイナリに差し替える (ソースからビルドすると
      # binary cache に無く、flake を変えた初回の CI で devShell の準備に約 3 分かかる)。Dependabot の nix PR が
      # 1.27.5 以上の nixpkgs を取り込んだら差し替えは外れ、以後のパッチ更新は flake.lock と一緒に上がる。
      # そのときこの分岐ごと消す
      patchGo =
        pkgs: base:
        if pkgs.lib.versionOlder base.version "1.27.5" then
          pkgs.stdenvNoCC.mkDerivation rec {
            pname = "go-bin";
            version = "1.27.5";
            src =
              let
                platform = with pkgs.stdenvNoCC.hostPlatform.go; "${GOOS}-${GOARCH}";
              in
              pkgs.fetchurl {
                url = "https://go.dev/dl/go${version}.${platform}.tar.gz";
                # https://go.dev/dl/?mode=json&include=all の sha256
                sha256 =
                  {
                    darwin-arm64 = "fc3e42ad253316ca380b8c79650e5949a2070035240bcba14020400eef19d2b0";
                    linux-amd64 = "174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91";
                    linux-arm64 = "6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb";
                  }
                  .${platform};
              };
            # strip は darwin の署名を壊す。配布物をそのまま置く
            dontFixup = true;
            installPhase = ''
              mkdir -p $out/share $out/bin
              cp -r . $out/share/go
              ln -s $out/share/go/bin/go $out/share/go/bin/gofmt $out/bin/
            '';
            # packages の buildGoModule が go の属性を読む
            passthru = { inherit (base) GOOS GOARCH CGO_ENABLED; };
            meta = { inherit (base.meta) platforms; };
          }
        else
          base;
      devGo = pkgs: patchGo pkgs pkgs.go_1_27;
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          # vulncheck は自分をビルドした Go より新しい go 行のモジュールを測れない
          # (package requires newer Go version)。pkgs.go は一つ前の系列に留まるので go_latest でビルドする。
          # 利用側が nixpkgs を follows させれば、利用側の nixpkgs の go_latest でビルドされる。
          # go_latest が 1.27.5 より古いあいだは devShell と同じ差し替えを当てる
          buildGoModule = pkgs.buildGoModule.override { go = patchGo pkgs pkgs.go_latest; };
        in
        {
          default = buildGoModule {
            pname = "go-arch-metrics";
            # 版の実体は plugin.json (tagpr が上げる)
            version = (builtins.fromJSON (builtins.readFile ./.claude-plugin/plugin.json)).version;
            src = self;
            # go.mod / go.sum を変えたら付け直す。CI の nix build が hash mismatch の got: で正しい値を出す
            vendorHash = "sha256-A9Zl4ZRy4RRwAmjSEx7TmGtKbH7YgPZczoA4PQlntRw=";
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
