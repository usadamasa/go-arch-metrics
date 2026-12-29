module github.com/usadamasa/go-arch-metrics

// net/http と encoding/json の脆弱性は go1.27.5 で修正された。
// GOTOOLCHAIN=local の手元ビルドでも、これより古い Go では失敗させる
go 1.27.5

require (
	github.com/securego/gosec/v2 v2.31.0
	go.yaml.in/yaml/v4 v4.0.0
	golang.org/x/crypto/x509roots/fallback v0.0.0-20261222204925-9fdfd382df7f
	golang.org/x/tools v0.54.0
	golang.org/x/vuln v1.11.0
)

require (
	github.com/ccojocar/zxcvbn-go v1.0.4 // indirect
	golang.org/x/mod v0.44.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/telemetry v0.0.0-20261209163622-71384a4e5764 // indirect
)

tool (
	github.com/usadamasa/go-arch-metrics/cmd/analyze-arch-lint
	github.com/usadamasa/go-arch-metrics/cmd/analyze-modularity
	github.com/usadamasa/go-arch-metrics/cmd/arch-baseline
	github.com/usadamasa/go-arch-metrics/cmd/vulncheck
)
