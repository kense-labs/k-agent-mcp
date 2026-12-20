# k-agent-mcp

K1766 · 工具协议客户端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

MCP 工具协议客户端目录分页发现器，校验协议版本与分页游标并按页切片返回工具列表与下一页游标。

## 架构与安装

根门面 [`agent_mcp.k`](agent_mcp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_mcp;`：

```sh
k add kense-labs/k-agent-mcp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_mcp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总工具数、分页游标、每页上限与协议版本共 24 组状态，验证分页边界无越界。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
