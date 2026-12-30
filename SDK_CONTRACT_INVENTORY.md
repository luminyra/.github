# 中台服务契约与 SDK 生成盘点

> 盘点基于 2026-12-30 工作区中的源码、生成产物和客户端 README。本文只记录当前事实与迁移建议，不改变任何服务契约或生成代码。

## 先读这三个定义

* **HTTP 来源**指面向调用方的 HTTP/JSON 路由契约。`sdk/contract/rpc.json` 只是“哪些方法进入客户端”的清单，文件名中的 `rpc` 不能单独证明服务已经暴露 gRPC。
* **RPC 来源**指服务端实际拥有的 RPC 契约和注册产物。Protobuf 服务只有在存在 `*_grpc.pb.go`、服务注册代码或明确的 RPC listener 时，才在本表标为“有 RPC”。内部调用不计入该服务的对外用户 RPC。
* **SDK 来源**分成两层。TypeScript、Swift、Kotlin 客户端由 `.github/sdk` 的生成器写入各服务自己的 `sdk/typescript`、`sdk/swift` 和 `sdk/kotlin`，Go SDK 位于 `sdk/go`，其中保留服务需要的手写 facade。`sdk/contract/` 只保存契约输入和契约测试，不保存语言 SDK 源码。

## 当前生成链路

### Protobuf-first

`bell`、`berth`、`crate`、`lark`、`murmur`、`till`、`ward` 的用户 API 位于 `api/proto/`。这些服务已经有 `api/buf.yaml`、`api/buf.gen.yaml`、`api/gen/go/**/*_grpc.pb.go` 和 `api/gen/go/**/*_trans.pb.go`。`google.api.http` 绑定同时描述 HTTP 路由，`*_trans.pb.go` 提供 Luminyra `rest.Gateway` 注册基础。

现有跨端生成器位于 ` .github/sdk/generate.mjs`。它使用 `protobufjs` 读取 Proto 文件，按照 `sdk/contract/rpc.json` 选择方法，解析 HTTP 绑定和字段，再生成 TypeScript、Swift、Kotlin 的 HTTP 客户端。` .github/sdk/runtime/` 提供三端共享 HTTP runtime。` .github/sdk/sync.sh` 把生成器复制到每个服务的 `sdk/typescript/tool/`，再把生成结果写入该服务的 `sdk/<language>/` 并检查入库源码。

每个服务的 `sdk/contract/` 只保存调用方契约和契约测试输入。`openapi.json` 是 OpenAPI-first 服务的 HTTP 契约，`rpc.json` 是公开方法与生成策略清单，`contract_test.go`、`server_test.go` 和 `contract.sh` 负责验证路由、字段绑定、鉴权和兼容性。它不是语言 SDK 的源码目录，也不承载发布包。最终 SDK 源码统一位于服务自己的 `sdk/go`、`sdk/typescript`、`sdk/swift` 和 `sdk/kotlin`。

这条链路已经是“Proto 作为事实来源”，但生成器仍然是 Luminyra 自己维护的 HTTP facade 生成器，不能把它等同于标准的 gRPC/Connect SDK 生成器。

### OpenAPI-first

`atoll`、`beacon`、`coffer`、`weir` 只有 `sdk/contract/openapi.json` 和 `sdk/contract/rpc.json`，没有面向用户 API 的 `api/proto/`、`*_grpc.pb.go` 或 `*_trans.pb.go`。` .github/sdk/openapi.mjs` 从 OpenAPI 3.1 子集生成 TypeScript、Swift、Kotlin 客户端，Go 的 `sdk/` 由服务代码手写 HTTP 请求封装。各服务的 `sdk/contract/contract_test.go` 会把 OpenAPI 文档与 HTTP handler 做一致性校验。

这些服务的 `sdk/contract/rpc.json` 仍然控制三端生成的命名、字段展平和 API facade 形态，但它不是 RPC 描述文件。`weir` 对 Ward 的 gRPC 使用是内部依赖，不代表 Weir 对外提供自己的用户 RPC。

### Mixed

`mast` 同时有 `api/proto/`、`api/gen/go/**/*_grpc.pb.go`、`api/gen/go/**/*_trans.pb.go` 和 `sdk/contract/openapi.json`。当前证据显示两套文件描述的 API 面并不完全相同，OpenAPI 主要覆盖 edge HTTP 路由，Proto 还覆盖内部或后台事件服务。因此在迁移前必须为每个 API 面指定唯一主契约，不能把同一组方法继续在 Proto 和 OpenAPI 中双写。

### 特殊协议

`parley` 有 `api/proto/parley/v1/backend.proto` 和生成的 gRPC backend server，但普通用户接入还包括手写 HTTP managed-meetings API、WebSocket 信令、WebRTC 媒体。它不在普通 `.github/sdk` HTTP SDK 链路中。

`pier` 没有普通用户 API 的 Proto 或 OpenAPI。它的主协议是自定义二进制 frame，承载 TCP 和 WebSocket 两种传输，协议说明位于 `pier/README.md`，公共 Go 约定位于 `pier/api/`，三端 SDK 也是按该协议手写。它不应强行接入 CRUD 型 HTTP SDK 生成器。

## 14 个服务的逐项矩阵

| 服务 | 分类 | HTTP 当前来源 | RPC 当前来源 | SDK 当前来源 | 推荐目标工具与决策 |
| --- | --- | --- | --- | --- | --- |
| **bell** | Protobuf-first | `api/proto/bell/v1/bell.proto` 的 `google.api.http`；由 `bell/api/gen/go/bell/v1/*_trans.pb.go` 注册到 REST gateway | 同一 Proto 的 `bell_grpc.pb.go`，服务端注册 `InboxService` | 三端由 ` .github/sdk/generate.mjs` + `sdk/contract/rpc.json` 生成 HTTP client；`bell/sdk/` 是手写 Go gRPC facade | 保留 Proto 主契约。用 Buf 编排 `protoc-gen-go`、gRPC/Connect 与 gateway，Protovalidate 做输入校验；Luminyra Forge 只负责三端 facade 和发布清单 |
| **berth** | Protobuf-first | `api/proto/berth/plugin/v1/*.proto` 的 HTTP 绑定；`*_trans.pb.go` 提供 gateway 注册 | `plugins_grpc.pb.go`、`admin_grpc.pb.go` 及对应注册代码 | 三端走统一 Proto 生成器；`berth/sdk/` 的插件 client 走 gRPC，`sdk/console/` 是手写 HTTP console client | 以 Proto 为唯一业务契约。Connect 或原生 gRPC 生成 RPC client，gateway 生成 HTTP 面，console API 单独登记为手写 facade |
| **crate** | Protobuf-first | `api/proto/crate/v1/crate.proto` 的 HTTP 绑定和 `crate_trans.pb.go` | `crate_grpc.pb.go`，另有 admin gRPC | 三端由统一 Proto 生成器生成；`crate/sdk/` 是手写 Go gRPC facade，上传/下载使用 HTTP | Proto 保持主契约。将文件传输的 HTTP 特例放进 Forge manifest，不要另建一套消息模型 |
| **lark** | Protobuf-first | `api/proto/lark/chat/v1/chat.proto` 的 HTTP 绑定和 `chat_trans.pb.go` | `chat_grpc.pb.go`、admin gRPC；流式聊天仍由 gRPC 语义驱动 | 三端生成 HTTP client；`lark/sdk/` 手写 Go gRPC facade 和流式辅助；push command 来自 `socket.proto` | Proto 统一请求/响应。Connect/gRPC 负责 RPC，gateway 负责 unary HTTP，WebSocket/push 作为 manifest 中的独立 streaming capability |
| **murmur** | Protobuf-first | `api/proto/murmur/v1/feed.proto` 的 HTTP 绑定和 `feed_trans.pb.go` | `feed_grpc.pb.go`、backend/admin gRPC | 三端生成 HTTP client；`murmur/sdk/` 手写 Go gRPC facade、事件和 webhook 辅助 | Proto + Buf + Connect/gateway。事件推送继续作为独立能力描述，不把 webhook 伪装成 RPC |
| **till** | Protobuf-first | `api/proto/till/payment/v1/payment.proto` 的 HTTP 绑定和 `payment_trans.pb.go` | `payment_grpc.pb.go`，包含 payment、credit、subscription、app-store 服务 | 三端生成 HTTP client；`till/sdk/` 手写 Go gRPC facade，usage 包直接依赖生成接口 | 金融写操作必须以 Proto/Protovalidate 为准，Forge 生成幂等键和错误映射，Connect/gRPC 与 gateway 共用同一服务定义 |
| **ward** | Protobuf-first | session、user、account、access、machine Proto 的 HTTP 绑定和各自 `*_trans.pb.go`；HTTP 还使用 `X-Ward-App` 等认证上下文 | 对应 `*_grpc.pb.go` 和 server registration | 三端生成 HTTP client；`ward/sdk/` 是手写认证、gateway、webhook 和 Go gRPC/HTTP 辅助 | Ward 是身份主契约。用 Buf breaking 检查、Protovalidate 和 Connect/gateway 统一生成，认证 header/token 作为 Forge 的安全策略，不散落到各语言模板 |
| **atoll** | OpenAPI-first | `sdk/contract/openapi.json`；HTTP handler 在 `atoll/internal/port/http`，`sdk/contract/contract_test.go` 负责对齐 | 没有用户 API gRPC 契约；集成测试里的 Ward gRPC 地址是外部依赖 | 三端由 ` .github/sdk/openapi.mjs` 从 OpenAPI 生成；`atoll/sdk/` 是手写 Go HTTP client | 短期继续 OpenAPI，但改用 OpenAPI Generator 或纳入统一 Forge 的 OpenAPI adapter。长期若需要 RPC，先把用户 API 迁为 Proto，再生成 RPC/HTTP 双面 |
| **beacon** | OpenAPI-first | `sdk/contract/openapi.json`；服务 `Handler()` 和 `internal/port/api` 手写路由 | 没有用户 API gRPC server；对 Mast、Ward 的 gRPC/HTTP 调用是内部 adapter | 三端由 OpenAPI 生成；`beacon/sdk/` 是手写 Go HTTP client，含 invitations 辅助 | 保留 OpenAPI 作为当前 HTTP 主契约，采用 OpenAPI Generator 或统一 adapter。内部 adapter 不进入对外 SDK manifest |
| **coffer** | OpenAPI-first | `sdk/contract/openapi.json`；README 列出的 `/v1/*` HTTP API 与 handler 对齐 | 没有用户 API gRPC 契约；内部发现、事件或 provider 调用不计入对外 RPC | 三端由 OpenAPI 生成；`coffer/sdk/` 是手写 Go HTTP client 和 webhook/event 辅助 | 当前用 OpenAPI Generator/adapter。若需要对外 RPC，先新增 Proto 主契约并做版本迁移，不从现有 OpenAPI 反推 gRPC |
| **weir** | OpenAPI-first | `sdk/contract/openapi.json`；`/weir/v1/*` HTTP API | 没有 Weir 用户 API gRPC server；测试中出现的 Ward gRPC client 是内部身份依赖 | 三端由 OpenAPI 生成；`weir/sdk/` 是手写 Go HTTP client、管理 API 和模型 provider transport | 保持 HTTP/OpenAPI 主契约。使用 OpenAPI Generator/adapter 生成基础模型，再由 Luminyra Forge 生成认证、分页和错误 facade |
| **mast** | Mixed | `sdk/contract/openapi.json` 的 edge 路由；`sdk/contract/contract_test.go` 对齐 HTTP handler | `api/proto/mast/v1` 和 `mast/admin/v1` 的 `*_grpc.pb.go`、`*_trans.pb.go`；当前更像内部/后台事件 RPC | 三端当前按 OpenAPI 生成；`mast/sdk/` 另有手写 Go gRPC facade/reporter | 先按 API 面拆分 manifest。edge 用户 API 选择 OpenAPI 或迁移到 Proto 其中一个并停止双写，事件/后台 RPC 单独保留 Proto。完成决策前禁止声称 Mast 已有单一统一契约 |
| **parley** | 特殊协议 | 手写 HTTP managed-meetings 和 admin 路由，无 `sdk/contract/openapi.json` | `api/proto/parley/v1/backend.proto` + `backend_grpc.pb.go`，由可选 gRPC listener 暴露给可信后端 | `parley/sdk/go` 的 Go gRPC/backend 和 HTTP admin 封装；`sdk/swift`、`sdk/kotlin`、`sdk/react` 是手写 WebRTC/WebSocket SDK | 控制面可用 Buf + gRPC/Connect 生成，媒体/信令保持专用 SDK。不要让普通 HTTP CRUD generator 生成 PeerConnection、WebRTC 或信令状态机 |
| **pier** | 特殊协议 | 无普通用户 HTTP API；HTTP 只用于 token/control 等辅助接口 | 无 gRPC 用户契约；主协议不是 gRPC，而是 TCP/WebSocket 上的自定义 binary frame | `pier/sdk/typescript`、`pier/sdk/swift`、`pier/sdk/kotlin` 与 `pier/sdk/go` 手写 frame、重连、push、心跳和会话逻辑 | 以自定义协议 schema/版本工具为主，必要时引入 Protobuf 只描述 frame payload。Forge 只做 manifest、版本和发布，不生成传输状态机 |

## 当前事实与推荐决策的边界

| 主题 | 当前事实 | 推荐决策 |
| --- | --- | --- |
| 主契约 | 7 个服务已经 Proto-first，4 个 OpenAPI-first，Mast mixed，Parley/Pier 特殊 | 新的业务服务默认 Proto-first。OpenAPI-first 允许保留，但必须在 manifest 中声明 `contract: openapi`，不能默认为 RPC |
| HTTP 生成 | Proto 服务由自研 `generate.mjs` 读取 `google.api.http`，OpenAPI 服务由 `openapi.mjs` 读取自定义 OpenAPI 子集 | Buf 负责描述文件、依赖、lint、breaking 和生成编排；HTTP 面选择 grpc-gateway 或 Connect HTTP。OpenAPI 仅作为现存服务的 adapter 或迁移过渡 |
| RPC 生成 | Proto 服务有官方 Go gRPC 产物，Go SDK 仍有不少手写 facade。OpenAPI-first 服务没有用户 RPC | 生成 Connect/gRPC client/server，业务 facade 保留手写薄层。不得根据 `rpc.json` 自动创建不存在的 RPC server |
| 多端 SDK | TS、Swift、Kotlin 由自研模板生成，runtime 也由仓库复制；生成结果入库。Go SDK 多为手写 | `luminyra/forge/` 做唯一编排入口，底层调用 Buf、Protobuf/Connect、grpc-gateway、OpenAPI Generator，负责 manifest、命名、认证、错误、发布和 drift check |
| 校验与兼容 | Proto 服务已有 Buf 配置的 lint/breaking 基础；OpenAPI 服务用 Go contract test；跨端生成没有统一 descriptor 产物 | Proto 引入 Protovalidate，CI 固定 `buf lint`、`buf breaking`、生成后 drift check。OpenAPI 服务保留 contract test，直到迁移完成 |
| `sdk/contract/rpc.json` | 同时承载方法 allowlist、命名、字段展平、`appId`、push 等生成策略 | 迁移到 Forge manifest。保留兼容读取期，逐服务迁移后让 `rpc.json` 只保留服务特有的公开能力配置 |

## 推荐的开源工具组合

| 层次 | 工具 | 用途 | 本仓库的落点 |
| --- | --- | --- | --- |
| 契约与依赖 | **Buf** | lint、format、breaking、依赖锁定、生成编排 | 每个 Proto 服务的 `api/buf.yaml`、`api/buf.gen.yaml`，最终由 `luminyra/forge` 统一调用 |
| RPC | **gRPC plugins**、**Connect** | Go server/client 以及 TypeScript 等语言的 RPC client | 代替手工复制的 RPC 类型和 transport facade，保留现有 gRPC 兼容性 |
| HTTP | **grpc-gateway** 或 **Connect HTTP** | 从 Proto HTTP annotation 提供 JSON/HTTP | 选择一个作为 Proto 服务的标准 HTTP 面，避免 `trans`、自定义 runtime、第三套 gateway 并存 |
| 校验 | **Protovalidate** | Proto 字段和消息级约束 | 放到契约层，SDK 只负责把服务端错误映射成各语言错误 |
| OpenAPI 过渡 | **OpenAPI Generator** | 继续支持 atoll、beacon、coffer、weir 和 Mast edge | 作为 Forge 的 `openapi` backend，不把 OpenAPI 逆向生成成 gRPC |
| 业务编排 | **Luminyra Forge** | manifest、公开方法筛选、命名、认证、runtime、版本、发布和 drift check | `luminyra/forge/`，只编排标准工具，不重新实现 protobuf 或 OpenAPI parser |
| 特殊实时协议 | 专用 schema/协议测试 + 手写 SDK | WebRTC、WebSocket、TCP frame、重连和流状态机 | parley、pier 单独 manifest，禁止套用 CRUD HTTP 模板 |

## 迁移顺序

1. **冻结现状**。把本文件的分类写入 `luminyra/forge` manifest，并把 `sdk/contract/rpc.json` 中的公开方法与 API 面逐项映射。先做 drift check，不重生成已有源码。
2. **完成 Protobuf 试点**。以 `bell` 为样板，Buf 生成 descriptor、Go gRPC/Connect 和 HTTP gateway，Protovalidate 只覆盖已存在的约束。将现有三端生成结果与新结果做 golden diff。
3. **批量迁移其余 Protobuf-first**。按 `berth`、`crate`、`lark`、`murmur`、`till`、`ward` 顺序迁移。每个服务必须同时通过 Proto lint/breaking、服务端注册测试、HTTP contract test、三端 SDK drift check，才进入下一个服务。
4. **纳管 OpenAPI-first**。先让 `atoll`、`beacon`、`coffer`、`weir` 使用 OpenAPI Generator backend，由统一 manifest 生成但保持 API 不变。补齐 operationId、错误模型和认证声明后，再逐个评估 Proto 迁移。
5. **解决 Mast 双契约**。列出 OpenAPI edge 与 Proto RPC 的方法集合，确认是否是两个独立 API 面。若同一业务面重复，选 Proto 或 OpenAPI 作为唯一主契约并删除另一份的生成职责；若确实独立，在 manifest 中拆成两个明确的 package。
6. **隔离特殊协议**。Parley 只把 backend control plane 纳入标准 Proto 工具链，媒体与信令继续专用 SDK。Pier 维护 frame schema、兼容版本和协议测试，Forge 只负责版本和发布元数据。
7. **统一发布**。所有生成 SDK 带契约版本、生成器版本和来源摘要，CI 拒绝未生成或与契约不一致的入库文件。迁移完成后保持 Go module path 和各语言 SDK 对外包名兼容，避免调用方一次性改名。

## 结论

现状已经具备统一契约的雏形：Proto 服务有 Buf 和 gRPC/HTTP 生成产物，OpenAPI 服务有契约测试，自研生成器已经能输出三端 SDK。主要缺口是生成编排、契约类型声明、Mast 双契约决策和 Go SDK 的重复手写层。

推荐单独维护 `luminyra/forge/` 作为编排项目，但不要把所有协议强行改成同一生成器。标准 CRUD 服务采用 Proto-first 或明确的 OpenAPI adapter，实时媒体和二进制长连接保留专用 SDK。这样既能接入 Buf、Connect、grpc-gateway、Protovalidate、OpenAPI Generator 等开源能力，也能保留 Luminyra 现有认证、命名、上传、推送和错误处理策略。
