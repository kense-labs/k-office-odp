# k-office-odp

K1386 · 开放演示格式 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OpenDocument 演示文稿（ODP）页面框架解析器，校验演示页数、画布宽高比与不支持的 3D 场景标记。

## 架构与安装

根门面 [`office_odp.k`](office_odp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_odp;`：

```sh
k add kense-labs/k-office-odp --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_odp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页数、宽高与 3D 扩展标记共 48 组 ODP 演示文档验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
