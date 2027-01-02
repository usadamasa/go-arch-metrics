# Changelog

## [2027.0102.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1231.0...2027.0102.0) - 2027-01-02

### Dependencies
- chore(deps): Bump patch-go from `e555d0d` to `ecaca13` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/165
- chore(deps): Bump nixpkgs from `23bf328` to `c4761e9` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/164
- chore(deps): Bump usadamasa/gh-manage from 2026.1229.6 to 2027.0102.0 in the gh-manage group by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/163
### Other
- ci: gh-manage の固定先を v2027.0102.0 へ進める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/160
- ci: Dependabot が gh-manage の更新を毎日見る by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/162

## [2026.1231.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1229.0...2026.1231.0) - 2026-12-31

### Bug Fixes
- ci: gh-manage の固定先を v2026.1231.0 へ進める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/158

## [2026.1229.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1220.0...2026.1229.0) - 2026-12-29

### Features
- claude-review のリスクを変更の内容で決める gh-manage の版へ上げる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/141
- claude-review を上限の回数で止める gh-manage の版へ上げる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/143
- ci: 低リスクの Dependabot PR に auto-merge を予約する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/144
- claude-review が 110,000 bytes までの差分を読む gh-manage v2026.1228.2 へ上げる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/147
- ci: issue のラベルを PR へ写し、リリースノートを種類で分ける by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/148
- ci: low の PR の自動マージの workflow を足す (dry-run) by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/152
- ci: 共有の action の固定先を gh-manage v2026.1229.2 へ進める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/155
- ci: gh-manage の固定先を v2026.1229.4 へ進める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/156
- ci: gh-manage の固定先を v2026.1229.6 へ進める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/157
### Bug Fixes
- ci: govulncheck の合否を symbol モードだけで決める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/145
### Refactoring
- build(nix): Go の差し替えを gh-manage の共有の定義に切り替える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/146
- skill の description を引くきっかけだけに縮める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/149
- このリポジトリで plugin-dev を有効にする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/150
### Documentation
- docs(skills): 「窓」「違反として数えない」を具体的な書き方に直す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/154
### Dependencies
- chore(deps): Bump actions/create-github-app-token from 3.4.0 to 3.5.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/139
- chore(deps): Bump Songmu/tagpr from 1.22.0 to 1.22.1 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/138
- chore(deps): Bump nixpkgs from `0e38b80` to `23bf328` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/140
- chore(deps): Bump github.com/securego/gosec/v2 from 2.30.0 to 2.31.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/136
- chore(deps): YAML のライブラリを go.yaml.in/yaml/v4 へ乗り換える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/151
- chore(deps): x509roots/fallback を v0.0.0-20261222204925-9fdfd382df7f に上げる by @usadamasa-tagpr[bot] in https://github.com/usadamasa/go-arch-metrics/pull/135
### Other
- ci: 週次の vulncheck で配布バイナリを binary モードでも検査する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/153

## [2026.1220.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1219.0...2026.1220.0) - 2026-12-20

### Dependencies
- chore(deps): Bump nixpkgs from `a349d4b` to `0e38b80` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/132
### Other Changes
- ci: claude-review の high-risk-paths を、このリポジトリで足す分だけにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/134

## [2026.1219.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1214.0...2026.1219.0) - 2026-12-19

### Dependencies
- chore(deps): x509roots/fallback を v0.0.0-20261215175312-e3d827ec6894 に上げる by @usadamasa-tagpr[bot] in https://github.com/usadamasa/go-arch-metrics/pull/126
- chore(deps): Bump golang.org/x/vuln from 1.10.0 to 1.11.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/129
- chore(deps): Bump nixpkgs from `2786a2a` to `a349d4b` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/131
### Other Changes
- build: gh-manage をタグで呼び、更新を Dependabot で受け取れるようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/128

## [2026.1214.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1114.0...2026.1214.0) - 2026-12-14

### Dependencies
- chore(deps): Bump nixpkgs from `1d06008` to `f9a75f4` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/103
- chore(deps): Bump nixpkgs from `f9a75f4` to `0490633` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/119
- chore(deps): Bump actions/create-github-app-token from 3.3.0 to 3.4.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/116
- chore(deps): Bump golang.org/x/tools from 0.52.0 to 0.53.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/118
- chore(deps): Bump golang.org/x/vuln from 1.9.0 to 1.10.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/117
- chore(deps): x509roots/fallback を v0.0.0-20261123192653-4dc4fb521066 に上げる by @usadamasa-tagpr[bot] in https://github.com/usadamasa/go-arch-metrics/pull/115
- chore(deps): Bump nixpkgs from `0490633` to `2786a2a` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/120
- chore(deps): x509roots/fallback を v0.0.0-20261204221139-988db5b9fb6e に上げる by @usadamasa-tagpr[bot] in https://github.com/usadamasa/go-arch-metrics/pull/122
### Other Changes
- build: setup-nix の修正を取り込み、Go 1.27.5 で脆弱性 4 件を解消する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/123
- ラベル claude-review で Claude のレビューを動かす workflow を足す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/125

## [2026.1114.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1111.1...2026.1114.0) - 2026-11-14

### Other Changes
- --strict で exit 1 にならない警告の文言を分かる形に直す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/111

## [2026.1111.1](https://github.com/usadamasa/go-arch-metrics/compare/2026.1111.0...2026.1111.1) - 2026-11-11

### Dependencies
- chore(deps): x509roots/fallback を v0.0.0-20261111072342-6c966a7517bf に上げる by @usadamasa-tagpr[bot] in https://github.com/usadamasa/go-arch-metrics/pull/108
### Other Changes
- x509roots/fallback を Dependabot から外し、週次の workflow で更新 PR を出す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/106
- flake: patchGo の go をソースビルドから go.dev の配布バイナリに替える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/109
- ci: setup-nix の nix store キャッシュを止める by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/110

## [2026.1111.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1107.0...2026.1111.0) - 2026-11-11

### Dependencies
- chore(deps): Bump nixpkgs from `31ecbac` to `1d06008` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/100
- chore(deps): Bump Songmu/tagpr from 1.21.3 to 1.22.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/99
- chore(deps): Bump github.com/securego/gosec/v2 from 2.29.0 to 2.30.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/93
### Other Changes
- Go を 1.27.4 に上げる (devShell・go.mod・配布 CLI) by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/102
- analyze-modularity: --quiet で --strict の判定結果だけを受け取れるようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/105

## [2026.1107.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1030.0...2026.1107.0) - 2026-11-07

### Dependencies
- chore(deps): Bump nixpkgs from `02c087f` to `31ecbac` by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/95
### Other Changes
- 測定対象から git が ignore するディレクトリとファイルを除く by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/90
- 文書で説明が付かない結果は実装を読まず issue にする方針を evaluate skill に書く by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/92
- ci: pull_request の types から edited を外す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/96
- ci: actions.lock の検証を gh-manage の verify-actions-lock に置き換える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/97
- analyze-modularity: any を使う interface 実装メソッドを未参照に数えない by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/98

## [2026.1030.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1028.0...2026.1030.0) - 2026-10-30

### Other Changes
- baseline.sh を Go の CLI (arch-baseline) で実装し直す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/85
- --strict が失敗に数える警告を evaluate skill の 1 つの表にまとめる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/87

## [2026.1028.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1027.0...2026.1028.0) - 2026-10-28

### Other Changes
- baseline の JSON を測った場所に依らない形にし、日付付きファイルをやめる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/81
- LOC 外れ値のしきい値を 1 つにそろえ、limit の由来を出す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/83

## [2026.1027.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1024.0...2026.1027.0) - 2026-10-27

### Other Changes
- ci: pull_request の types に edited を足し、base の付け替えで CI を走り直す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/73
- analyze-modularity: Ce を自分の宣言の数で数え、依存先の統合で呼び手が動かないようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/71
- analyze-modularity: --baseline で base から D を悪くしたパッケージだけを落とす by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/72
- docs: 開発者向けの md から「正本」を除き、添削を当てる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/80

## [2026.1024.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1021.0...2026.1024.0) - 2026-10-24

### Bug Fixes 🐛
- baseline.sh が golangci-lint と gosec の実行の失敗を握りつぶさないようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/64
### Dependencies
- build(deps): Bump actions/create-github-app-token from 3.2.0 to 3.3.0 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/56
- build(deps): Bump actions/checkout from 6.0.3 to 7.0.1 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/55
- build(deps): Bump Songmu/tagpr from 1.20.3 to 1.21.3 by @dependabot[bot] in https://github.com/usadamasa/go-arch-metrics/pull/54
### Other Changes
- build(go): GO-2026-6809 のため go.mod に toolchain go1.26.10 を足す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/61
- ci: setup-nix を gh-manage の共有 action へ移行する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/63
- analyze-modularity: 外から参照されない exported で API surface を判定する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/67
- analyze-modularity: コメントだけ・空白だけの commit を揮発性に数えない by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/68

## [2026.1021.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.5...2026.1021.0) - 2026-10-21

### Other Changes
- devShell の go を 1.26.10、配布バイナリの go を 1.27.3 に上げる (GO-2026-6809) by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/51
- Dependabot で go.mod・GitHub Actions・flake.lock の更新 PR を出す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/52
- devShell の Go も Dependabot の nix PR で上がるようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/57
- ci: govulncheck を週次で定期実行する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/59

## [2026.1018.5](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.4...2026.1018.5) - 2026-10-18

### Other Changes
- fix(analyze-arch-lint): scope-packages を同じディレクトリに並ぶパッケージ数で数える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/48

## [2026.1018.4](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.3...2026.1018.4) - 2026-10-18

### Other Changes
- setup: CLI を plugin の版の tag で取り、tag の commit と照合する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/44
- flake: package を go_latest でビルドし、go 1.27 の利用側で vulncheck を測れるようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/45

## [2026.1018.3](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.2...2026.1018.3) - 2026-10-18

### Other Changes
- fix(measure): baseline.sh は PATH に無いツールを go.mod の tool directive から呼ぶ by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/41

## [2026.1018.2](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.1...2026.1018.2) - 2026-10-18

### Other Changes
- build(nix): CLI 3 本を flake の packages.default として出す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/38
- fix(analyze-modularity): --strict は actionable な警告だけを失敗に数える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/37
- feat(analyze-modularity): 非揮発の Zone of Pain を actionable から外す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/39
- docs(plugin): description から spm-go の名前を外す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/34

## [2026.1018.1](https://github.com/usadamasa/go-arch-metrics/compare/2026.1018.0...2026.1018.1) - 2026-10-18

### Other Changes
- analyze-modularity を go list で列挙し、git が ignore するパッケージを測らない by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/30
- govulncheck を組み込み、sandbox の中でも脆弱性スキャンが通るようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/32

## [2026.1018.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.0927.0...2026.1018.0) - 2026-10-18

### Other Changes
- fix(measure): spm-go を PATH の go と同じ GOROOT で呼び、0 件を失敗にする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/18
- chore(aqua): golangci-lint を v2.14.0 に上げる by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/21
- ci: ci-status-check を always() 形に直す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/22
- chore: 開発ツールの管理を aqua から nix の devShell へ移す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/23
- chore: nix 移行の後始末と gh-actions-lock の導入 by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/24
- spm-go への依存をやめ、Ca/Ce/A/I/D を analyze-modularity で算出する by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/28

## [2026.0927.0](https://github.com/usadamasa/go-arch-metrics/compare/2026.0919.3...2026.0927.0) - 2026-09-27

### Other Changes
- chore: 配布経路を usadamasa/agents-marketplace へ移す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/12
- fix(analyze-arch-lint): ルート直下の main パッケージを component に数える by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/13
- chore: tagpr でリリース PR を作るようにする by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/15

## [2026.0919.3](https://github.com/usadamasa/go-arch-metrics/compare/2026.0919.0...2026.0919.3) - 2026-09-19

### Other Changes
- chore: aqua の使い方とツールの入れ方の記述を外す by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/11
- fix(measure): go-arch-lint と spm-go の実行失敗を握りつぶさない by @usadamasa in https://github.com/usadamasa/go-arch-metrics/pull/10
