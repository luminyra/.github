<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://images.luminyra.dev/luminyra/github/.github/readme-banner-dark.webp">
  <img alt="Luminyra: seven small libraries for Go 1.27 and later" src="https://images.luminyra.dev/luminyra/github/.github/readme-banner.webp" width="100%">
</picture>

<p align="center">
  <b>Seven small Go libraries. Each does one job, with the standard library alone.</b>
  <br>
  <sub>Generic methods&nbsp;&nbsp;·&nbsp;&nbsp;Iterators&nbsp;&nbsp;·&nbsp;&nbsp;Zero dependencies&nbsp;&nbsp;·&nbsp;&nbsp;Benchmarked</sub>
</p>

<p align="center">
  <a href="https://go.dev/doc/devel/release"><img alt="Go 1.27+" src="https://img.shields.io/badge/Go-1.27%2B-c8763a?style=flat-square&logo=go&logoColor=white&labelColor=3b2a22"></a>
  <img alt="Zero dependencies" src="https://img.shields.io/badge/dependencies-zero-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="Test coverage of at least 95%" src="https://img.shields.io/badge/coverage-%E2%89%A595%25-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="MIT License" src="https://img.shields.io/badge/license-MIT-c8763a?style=flat-square&labelColor=3b2a22">
</p>

<br>

<p align="center">
  <a href="https://github.com/luminyra/memo"><img width="49%" alt="memo: one load for concurrent misses" src="https://images.luminyra.dev/luminyra/github/memo/readme-banner.webp"></a>
  <a href="https://github.com/luminyra/ioc"><img width="49%" alt="ioc: resolve services by type" src="https://images.luminyra.dev/luminyra/github/ioc/readme-banner.webp"></a>
</p>
<p align="center">
  <a href="https://github.com/luminyra/errs"><img width="49%" alt="errs: keep the cause, add context" src="https://images.luminyra.dev/luminyra/github/errs/readme-banner.webp"></a>
  <a href="https://github.com/luminyra/sl"><img width="49%" alt="sl: keep every error, sample the noise" src="https://images.luminyra.dev/luminyra/github/sl/readme-banner.webp"></a>
</p>
<p align="center">
  <a href="https://github.com/luminyra/coll"><img width="49%" alt="coll: pull only what you need" src="https://images.luminyra.dev/luminyra/github/coll/readme-banner.webp"></a>
  <a href="https://github.com/luminyra/fp"><img width="49%" alt="fp: chain operations that may fail" src="https://images.luminyra.dev/luminyra/github/fp/readme-banner.webp"></a>
</p>
<p align="center">
  <a href="https://github.com/luminyra/rx"><img width="49%" alt="rx: merge events as they arrive" src="https://images.luminyra.dev/luminyra/github/rx/readme-banner.webp"></a>
</p>

<br>

## Choose a library

| I want to… | Use |
| :-- | :-- |
| Cache slow database or API lookups | [**memo**](https://github.com/luminyra/memo) |
| Wire up services by type and close them in order | [**ioc**](https://github.com/luminyra/ioc) |
| Attach error codes, typed context and stack traces to errors | [**errs**](https://github.com/luminyra/errs) |
| Redact, sample or route `log/slog` output, and log HTTP requests | [**sl**](https://github.com/luminyra/sl) |
| Filter, transform and group collections with lazy pipelines | [**coll**](https://github.com/luminyra/coll) |
| Handle missing values and chain steps that can fail | [**fp**](https://github.com/luminyra/fp) |
| Combine event streams from channels, timers or iterators | [**rx**](https://github.com/luminyra/rx) |

## Get started

Each library is its own module. Add the one you need:

```sh
go get github.com/luminyra/coll@latest
```

```go
labels := coll.Of(1, 2, 3, 4, 5, 6).
	Filter(func(n int) bool { return n%2 == 0 }).
	Map(strconv.Itoa). // a generic method: Seq[int] becomes Seq[string]
	Take(2).
	Collect() // ["2" "4"]
```

Every README starts with a complete, runnable program and reports measured performance. The full API, with tested examples, is on [pkg.go.dev](https://pkg.go.dev/search?q=github.com%2Fluminyra).

<br>

<p align="center">
  <a href="https://github.com/luminyra/.github/blob/main/CONTRIBUTING.md">Contributing</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/SUPPORT.md">Getting help</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/SECURITY.md">Security</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/CODE_OF_CONDUCT.md">Code of conduct</a>
  <br>
  <sub>All libraries are released under the MIT License.</sub>
</p>
