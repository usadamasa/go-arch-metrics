---
name: develop
description: >-
  Use when working on the go-arch-metrics repository itself: preparing the local toolchain
  and running the checks that CI runs.
  Triggers for requests like "task lint が落ちる", "CI と同じチェックをローカルで回したい",
  "このリポジトリの開発環境を用意して", "PR を出す前に検証して".
---

# このリポジトリの開発

`go-arch-metrics` 自体を触るときの環境準備と検証を扱う。ディレクトリのレイアウト、
skill を書くときの決めごと、リリース手順はリポジトリルートの `AGENTS.md`。

測定対象プロジェクト側にツールを入れる話は `go-arch-metrics:setup`。ここは
このリポジトリの開発者向け。

## 環境

Go と lint のツール (`shellcheck` を含む) は `flake.nix` の devShell が揃え、
`.envrc` (nix-direnv の `use flake`) が読み込む。
版は `flake.lock` が固定する nixpkgs で決まり、上げるときは `nix flake update`。
`flake.lock`・`go.mod`・GitHub Actions の更新 PR は Dependabot が週次で出す (`.github/dependabot.yml`)。
devShell の go は `go.mod` の `go` 行と同じバージョン (`go_1_27`) にし、`GOTOOLCHAIN=local` でずれを即座に落とす。

`golang.org/x/crypto/x509roots/fallback` (vulncheck が埋め込む roots) は Dependabot が解決できないので、
`.github/workflows/update-x509roots.yaml` が週次で最新へ上げる PR を開く。

この plugin の CLI (`cmd/` 配下) は devShell に入れない。`task lint` が `go run ./cmd/...` で
このリポジトリのソースから動かす。

## 検証

task が何を回すかは `task --list` を見る (各 task の説明は `Taskfile.yml` の `desc` にある)。
ここでは CI のどの job に対応するかだけを持つ。

| コマンド | CI job |
|---------|--------|
| `task test` | go-test |
| `task lint` | go-lint |
| `task vulncheck` | go-lint (`task lint` が呼ぶ) / vulncheck.yaml (週次と手動実行) |
| `task build` | — |
| `shellcheck .github/scripts/*.sh` | shellcheck |
| `claude plugin validate --strict .` | plugin-validate |

PR を出す前にこの全部を通す。job の定義は `.github/workflows/ci.yaml`。
コードが変わらなくても新しく公開された脆弱性を拾うため、`.github/workflows/vulncheck.yaml` が
`task vulncheck` (symbol モード) を週次で回し、合否を決める。続けて回す `task vulncheck:module` は
到達しない脆弱性や修正版の無い脆弱性でも落ちるので、結果を job summary に出すだけにする。
最後に `nix build` した packages.default のバイナリへ `task vulncheck:binary` (binary モード) をかける。
symbol と module のモードは devShell の Go で標準ライブラリの版を判定するので、go_latest でビルドする
配布バイナリの Go はこのステップだけが見る。到達の判定が粗いので、これも job summary に出すだけにする。

## つまずきどころ

- **`analyze-arch-lint --strict` が落ちたとき**: 指標の意味・しきい値・対処は
  `analyze-arch-lint --metrics` が出す。ドキュメント側に表を書き写さない
- **配布用の skill (`skills/`) を足したとき**: `.claude-plugin/plugin.json` の `skills`
  に追記する。追記しないと `claude plugin validate --strict skills` は通っても plugin
  からは見えない。このリポジトリ自身のための skill (`.claude/skills/`) は plugin の
  外なので追記しない
- **`task lint` が `git diff --exit-code -- internal/schema` で落ちたとき**: `baseline.schema.json` を
  直したのに生成し直していないか、生成したファイルを stage していない。`task generate` で生成して
  commit する。生成器は `go run` で版を固定して取るので、初回はネットワークが要る
