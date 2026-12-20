# k-template-uri

K0369 · 地址模板 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 6570 URI 模板展开器，支持简单展开 {var}、保留展开 {+var}、路径段 {/var} 与百分号编码，拒绝未闭合花括号与非法操作符。

## 架构与安装

根门面 [`template_uri.k`](template_uri.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import template_uri;`：

```sh
k add kense-labs/k-template-uri --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](template_uri.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖简单/路径/保留展开、空格百分号编码 (%20)、未闭合表达式与未知操作符共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
