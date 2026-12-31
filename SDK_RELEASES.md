# SDK 发布规范

每个中台服务把生成后的 SDK 放在服务自己的 `sdk/` 目录中。SDK 与服务根模块独立版本化，发布时使用带目录前缀的 Git tag。历史 tag 保持不变，新版本遵循本规范。

## 目录与版本

```text
sdk/
├── go/          # Go module
├── typescript/  # npm package（存在时）
├── react/       # React/npm package（存在时）
├── swift/       # Swift Package（存在时）
└── kotlin/      # Gradle/Maven package（存在时）
```

同一个 SDK 版本使用同一个 `X.Y.Z`，但各语言包仍保留自己的包管理元数据。

| 产物 | 版本来源 | Git tag | 示例引用 |
| --- | --- | --- | --- |
| 服务根 Go module | 根目录 `go.mod` | `v0.16.0` | `go get github.com/luminyra/atoll@v0.16.0` |
| Go SDK | `sdk/go/go.mod` 的 module 路径 | `sdk/go/v0.1.0` | `go get github.com/luminyra/atoll/sdk/go@v0.1.0` |
| TypeScript SDK | `sdk/typescript/package.json` 的 `version` | `sdk/typescript/v0.1.0` | `npm install @luminyra/atoll@0.1.0` |
| 浏览器辅助包 | `sdk/typescript/web/package.json` 的 `version` | `sdk/typescript/web/v0.1.0` | `npm install @luminyra/crate-upload@0.1.0` |
| React SDK | `sdk/react/package.json` 的 `version` | `sdk/react/v0.1.0` | `npm install @luminyra/parley-react@0.1.0` |
| Swift SDK | SwiftPM 由 Git tag 解析版本 | `sdk/swift/v0.1.0` | Swift Package URL + `from: "0.1.0"` |
| Kotlin SDK | `sdk/kotlin/gradle.properties` 或 Gradle `version` | `sdk/kotlin/v0.1.0` | Maven/Gradle 坐标使用 `0.1.0` |
| 一组 SDK 的协调发布 | 各语言包版本必须一致 | `sdk/v0.1.0` | 仅作为同一契约版本的发布标记 |

`vX.Y.Z` 只表示服务根模块。`sdk/vX.Y.Z` 不替代语言专属 tag，语言包仍应按需分别发布。协调 tag 只有在所有参与发布的 SDK 元数据都已经更新并通过检查时才创建。React SDK 使用 `sdk/react/vX.Y.Z`，与 TypeScript SDK 一样从 npm 包元数据读取版本。

## Go module 规则

`sdk/go/go.mod` 必须使用完整的子目录 module 路径：

```go
module github.com/luminyra/<service>/sdk/go
```

服务内的导入、`go.mod`、`go.sum`、示例和文档都必须引用 `github.com/luminyra/<service>/sdk/go`。本地 `replace` 的目标路径仍按所在 `go.mod` 的相对位置计算。历史兼容 fixture 可以保留旧路径，但必须明确标注为历史测试数据。

Go SDK 的 tag 必须是 `sdk/go/vX.Y.Z`。Go module proxy 会把它识别为 `sdk/go` 子模块的版本。不要把 `sdk/vX.Y.Z` 当作 Go SDK 的唯一版本 tag。

## 发布流程

1. 从契约和生成器版本生成 SDK，并把生成结果提交到服务仓库的 `sdk/` 目录。
2. 更新对应语言包的版本字段。Go 只需保证 module 路径正确，TypeScript、React、Kotlin 必须写入包版本，Swift 由 tag 提供版本。
3. 更新 `CHANGELOG.md`，在对应条目中写入完整 tag，例如 `Released as \`sdk/typescript/v0.1.0\``。
4. 推送语言专属 tag。服务仓库的 release workflow 必须同时匹配 `v*` 与 `**/v*`，这样两级 SDK tag（例如 `sdk/typescript/v0.1.0`）才会触发。共享 release workflow 会先通过包版本与 module 路径检查，再执行语言对应的构建检查。
5. TypeScript 和 React 的 tag 会自动发布到 npm，见下一节。
6. 需要把多种语言作为同一契约快照发布时，再推送 `sdk/vX.Y.Z` 协调 tag。该 tag 不能覆盖或重写已有 tag。
7. GitHub Release 由独立的 publish workflow 创建。目录前缀的 SDK release 默认不标记为 latest。

## 发布到 npm

`sdk/typescript/vX.Y.Z`、`sdk/typescript/web/vX.Y.Z` 和 `sdk/react/vX.Y.Z` 这三类 tag 推送后，仓库的 `release.yml` 会调用共享的 `npm.yml`，测试、打包并把该版本发布到 [npmjs.com](https://www.npmjs.com/org/luminyra)。仓库里不保存 npm token：npm 通过 [Trusted Publishing](https://docs.npmjs.com/trusted-publishers) 信任对应仓库的 `release.yml`。

- `package.json` 必须有 `license`、与仓库一致的 `repository.url` 和 `repository.directory`，否则检查或 npm 会拒绝发布。包目录里要有 `LICENSE`。
- npm 上已有的版本不能覆盖，要修正就发新版本。同一 tag 的任务重跑时，已发布的版本会跳过。
- 不要重命名 `release.yml`。npm 按文件名校验，改名后要重新配置。
- 新增一个包时，npm 要求包先存在，才能配置信任关系。首次由 `luminyra` 组织的 owner 手动运行 `npm publish --access public`，再运行：

  ```sh
  npm trust github @luminyra/<包名> --repo luminyra/<仓库> --file release.yml --allow-publish
  ```

  需要 npm 11.15 或更高版本。配置后两天内要通过 tag 成功发布一次，否则信任关系会过期。

## 版本兼容

- 修复错误、增加可选字段或保持源码兼容的变更递增 patch 或 minor 版本。
- 删除 API、改变必填字段、改变 wire 或错误语义属于不兼容变更，1.0 之前递增 minor 版本，1.0 起递增 major 版本。
- Protobuf 服务先通过 Buf breaking 检查，OpenAPI 服务先通过 contract test。生成器或 runtime 的变更也要写入 changelog。
- 生成文件必须和契约、生成器版本一致。不要手工修改生成的模型和 transport。

## 发布前检查

```sh
# Go SDK
(cd sdk/go && go list ./...)

# TypeScript SDK（存在时）
(cd sdk/typescript && npm ci && npm test)

# Kotlin SDK（存在时）
(cd sdk/kotlin && ./gradlew test)

# Swift SDK（存在时）
swift test
```

CI 会根据 tag 自动执行适用的检查。没有某种语言目录的服务不需要伪造该语言的 tag。
