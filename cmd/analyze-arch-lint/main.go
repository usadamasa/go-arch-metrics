// analyze-arch-lint は .go-arch-lint.yml 自体の健全性を評価する｡
//
// go-arch-lint check が見るのは「コードが設定に違反していないか」だけで、
// 設定そのものが劣化していく方向 (パッケージを 1 つ足すたびに component を 1 つ
// 足す運用) は検出できない｡そこを数値にする｡
package main

import (
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"go/parser"
	"go/token"
	"maps"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"

	"go.yaml.in/yaml/v4"

	"github.com/usadamasa/go-arch-metrics/internal/tracked"
)

func main() {
	archFile := flag.String("arch-file", ".go-arch-lint.yml", "arch ファイルのパス (プロジェクトディレクトリからの相対)")
	asJSON := flag.Bool("json", false, "JSON で出力する")
	strict := flag.Bool("strict", false, "しきい値を超えたら exit code 1 を返す")
	showMetrics := flag.Bool("metrics", false, "指標の一覧・しきい値・意味・対処を出力して終わる")
	th := thresholds{}
	flag.Float64Var(&th.singletonRatio, "max-singleton-ratio", 0.5, "1 パッケージしか含まない component の割合の上限")
	flag.Float64Var(&th.compilerScopedRatio, "max-compiler-scoped-ratio", 0.3, "Go の internal 規則が既にスコープしている辺の割合の上限")
	flag.IntVar(&th.maxUnusedEdges, "max-unused-edges", 0, "未使用の mayDependOn の数の上限")
	flag.IntVar(&th.maxScopePackages, "max-scope-packages", 10, "internal の 1 つのディレクトリの直下に並ぶパッケージ数の上限")
	flag.Parse()

	if *showMetrics {
		if _, err := os.Stdout.WriteString(renderMetrics(th)); err != nil {
			fail(err)
		}
		return
	}

	dir := "."
	if args := flag.Args(); len(args) > 0 {
		dir = args[0]
	}
	absDir, err := filepath.Abs(dir)
	if err != nil {
		fail(err)
	}

	cfg, err := loadConfig(filepath.Join(absDir, *archFile))
	if err != nil {
		fail(err)
	}
	g, err := collectGraph(absDir, *archFile)
	if err != nil {
		fail(err)
	}

	r := analyze(cfg, g)

	var out []byte
	if *asJSON {
		encoded, err := json.MarshalIndent(r, "", "  ")
		if err != nil {
			fail(err)
		}
		out = append(encoded, '\n')
	} else {
		out = []byte(renderReport(r))
	}
	if _, err := os.Stdout.Write(out); err != nil {
		fail(err)
	}

	if *strict {
		if violations := checkThresholds(r, th); len(violations) > 0 {
			for _, v := range violations {
				fmt.Fprintln(os.Stderr, v)
			}
			os.Exit(1)
		}
	}
}

func fail(err error) {
	fmt.Fprintf(os.Stderr, "エラー: %v\n", err)
	os.Exit(1)
}

func loadConfig(path string) (archConfig, error) {
	data, err := os.ReadFile(path) // #nosec G304 -- CLIツール: パスはフラグ引数由来
	if err != nil {
		return archConfig{}, fmt.Errorf("arch ファイルを読めません: %w", err)
	}
	var cfg archConfig
	if err := yaml.Unmarshal(data, &cfg); err != nil {
		return archConfig{}, fmt.Errorf("arch ファイルの解釈に失敗: %w", err)
	}
	if len(cfg.Components) == 0 {
		return archConfig{}, fmt.Errorf("%s に components がありません", path)
	}
	return cfg, nil
}

// mappingPayload は go-arch-lint mapping --json の必要部分｡
type mappingPayload struct {
	Payload struct {
		ProjectDirectory string
		ModuleName       string
		MappingGrouped   []struct {
			ComponentName string
			FileNames     []string
		}
	}
}

// collectGraph は component とパッケージの対応を go-arch-lint mapping から、
// 実際の import を git が追跡するファイルの import 文から集める｡glob の解釈は go-arch-lint に任せる｡
// git が ignore するファイルは、対応にも import の集計にも入れない｡
func collectGraph(absDir, archFile string) (graph, error) {
	g := graph{
		componentPkgs: map[string][]string{},
		imports:       map[string][]string{},
		testImports:   map[string][]string{},
	}

	selected, err := tracked.List(absDir, []string{goWorkOff})
	if err != nil {
		return g, err
	}

	raw, err := run(absDir, "go-arch-lint", "mapping", "--json", "--output-color=false",
		"--project-path", absDir, "--arch-file", archFile)
	if err != nil {
		return g, err
	}
	var m mappingPayload
	if err := json.Unmarshal([]byte(raw), &m); err != nil {
		return g, fmt.Errorf("go-arch-lint mapping の出力を解釈できません: %w", err)
	}

	for _, grp := range m.Payload.MappingGrouped {
		seen := map[string]bool{}
		for _, f := range grp.FileNames {
			if selected.Ignored(f) {
				continue
			}
			rel, err := filepath.Rel(m.Payload.ProjectDirectory, filepath.Dir(f))
			if err != nil {
				return g, fmt.Errorf("パッケージパスを相対化できません: %w", err)
			}
			if !seen[rel] {
				seen[rel] = true
				g.componentPkgs[grp.ComponentName] = append(g.componentPkgs[grp.ComponentName], rel)
			}
		}
	}

	pkgs := make([]packageImports, 0, len(selected.Packages))
	for _, p := range selected.Packages {
		pi := packageImports{importPath: p.ImportPath}
		var err error
		if pi.imports, err = fileImports(p.Dir, p.GoFiles, p.CgoFiles); err != nil {
			return g, err
		}
		if pi.testImports, err = fileImports(p.Dir, p.TestGoFiles); err != nil {
			return g, err
		}
		if pi.xTestImports, err = fileImports(p.Dir, p.XTestGoFiles); err != nil {
			return g, err
		}
		pkgs = append(pkgs, pi)
	}

	g.imports, g.testImports = normalizeImports(pkgs, m.Payload.ModuleName)
	if len(g.imports) == 0 {
		return g, fmt.Errorf("%s に Go パッケージが見つかりません", absDir)
	}
	return g, nil
}

// packageImports は 1 パッケージの import を、go list の Imports・TestImports・XTestImports と同じ区分で持つ｡
type packageImports struct {
	importPath   string
	imports      []string
	testImports  []string
	xTestImports []string
}

// fileImports は dir の files (go list が build constraint で選んだもの) の import を重複なく並べて返す｡
func fileImports(dir string, fileLists ...[]string) ([]string, error) {
	fset := token.NewFileSet()
	seen := map[string]bool{}
	for _, files := range fileLists {
		for _, name := range files {
			f, err := parser.ParseFile(fset, filepath.Join(dir, name), nil, parser.ImportsOnly)
			if err != nil {
				return nil, fmt.Errorf("import を読めません: %w", err)
			}
			for _, spec := range f.Imports {
				path, err := strconv.Unquote(spec.Path.Value)
				if err != nil {
					return nil, fmt.Errorf("%s の import を解釈できません: %w", name, err)
				}
				seen[path] = true
			}
		}
	}
	return slices.Sorted(maps.Keys(seen)), nil
}

// normalizeImports は pkgs をモジュール相対のパッケージ名で引ける形にする｡
// ルート直下のパッケージは go-arch-lint mapping 側の filepath.Rel に合わせて "." にする｡
func normalizeImports(pkgs []packageImports, module string) (imports, testImports map[string][]string) {
	imports = map[string][]string{}
	testImports = map[string][]string{}
	prefix := module + "/"
	rel := func(path string) string {
		if path == module {
			return "."
		}
		return strings.TrimPrefix(path, prefix)
	}
	trim := func(paths []string) []string {
		var out []string
		for _, imp := range paths {
			out = append(out, rel(imp))
		}
		return out
	}
	for _, p := range pkgs {
		pkg := rel(p.importPath)
		imports[pkg] = trim(p.imports)
		testImports[pkg] = append(trim(p.testImports), trim(p.xTestImports)...)
	}
	return imports, testImports
}

// goWorkOff は go.work を無視させる｡go.work があると cmd/ 単体のモジュールとして go list が通らない｡
const goWorkOff = "GOWORK=off"

func run(dir, name string, args ...string) (string, error) {
	cmd := exec.Command(name, args...) // #nosec G204 -- 呼び出し側は "go-arch-lint" のリテラルのみ
	cmd.Dir = dir
	cmd.Env = append(os.Environ(), goWorkOff)
	out, err := cmd.Output()
	if err != nil {
		var stderr string
		var ee *exec.ExitError
		if errors.As(err, &ee) {
			stderr = strings.TrimSpace(string(ee.Stderr))
		}
		return "", fmt.Errorf("%s の実行に失敗: %w: %s", name, err, stderr)
	}
	return string(out), nil
}
