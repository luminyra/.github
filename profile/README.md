<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://images.luminyra.dev/luminyra/brand/profile-dark.webp">
  <img alt="Luminyra portrait with warm dry-brush strokes." src="https://images.luminyra.dev/luminyra/brand/profile-light.webp" width="100%">
</picture>

<p align="center">
  <b>Small Go libraries. Each does one job, with no third-party dependencies.</b>
  <br>
  <sub>Generic methods&nbsp;&nbsp;·&nbsp;&nbsp;Iterators&nbsp;&nbsp;·&nbsp;&nbsp;No third-party dependencies&nbsp;&nbsp;·&nbsp;&nbsp;Benchmarked</sub>
</p>

<p align="center">
  <a href="https://go.dev/doc/devel/release"><img alt="Go 1.27+" src="https://img.shields.io/badge/Go-1.27%2B-c8763a?style=flat-square&logo=go&logoColor=white&labelColor=3b2a22"></a>
  <img alt="No third-party dependencies" src="https://img.shields.io/badge/third--party%20deps-none-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="Test coverage of at least 95%" src="https://img.shields.io/badge/coverage-%E2%89%A595%25-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="MIT License" src="https://img.shields.io/badge/license-MIT-c8763a?style=flat-square&labelColor=3b2a22">
</p>

<br>

<table align="center">
  <tr>
    <td align="center"><a href="https://github.com/luminyra/memo"><img src="https://images.luminyra.dev/luminyra/github/memo/cover.webp" alt="A golden key rests in an olive cache slot connected to request tags." width="360"><br><strong>memo</strong></a></td>
    <td align="center"><a href="https://github.com/luminyra/ioc"><img src="https://images.luminyra.dev/luminyra/github/ioc/cover.webp" alt="An amber joint and a blue block hover above matching sockets." width="360"><br><strong>ioc</strong></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/luminyra/errs"><img src="https://images.luminyra.dev/luminyra/github/errs/cover.webp" alt="A cracked wax seal wrapped in parchment and tagged for context." width="360"><br><strong>errs</strong></a></td>
    <td align="center"><a href="https://github.com/luminyra/sl"><img src="https://images.luminyra.dev/luminyra/github/sl/cover.webp" alt="A log press processes a paper slip beside labeled log cards." width="360"><br><strong>sl</strong></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/luminyra/coll"><img src="https://images.luminyra.dev/luminyra/github/coll/cover.webp" alt="A ticket press separates numbered stubs from a strip of illustrated tickets." width="360"><br><strong>coll</strong></a></td>
    <td align="center"><a href="https://github.com/luminyra/fp"><img src="https://images.luminyra.dev/luminyra/github/fp/cover.webp" alt="A sage-green mechanical track connects several stages above a coral path." width="360"><br><strong>fp</strong></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/luminyra/rx"><img src="https://images.luminyra.dev/luminyra/github/rx/cover.webp" alt="Indigo and coral signal pulses converge into a single stream." width="360"><br><strong>rx</strong></a></td>
    <td align="center"><a href="https://github.com/luminyra/conc"><img src="https://images.luminyra.dev/luminyra/github/conc/cover.webp" alt="A tabletop dispatch fixture meters work with a brass admission bar and parallel tracks." width="360"><br><strong>conc</strong></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/luminyra/resil"><img src="https://images.luminyra.dev/luminyra/github/resil/cover.webp" alt="A spring-return circuit breaker with separated copper contacts and a timer." width="360"><br><strong>resil</strong></a></td>
    <td></td>
  </tr>
</table>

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
| Limit concurrent work, queue jobs or share in-flight results | [**conc**](https://github.com/luminyra/conc) |
| Retry, circuit-break, cap, rate-limit and time out calls to unreliable services | [**resil**](https://github.com/luminyra/resil) |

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
