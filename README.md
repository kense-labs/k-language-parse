# k-language-parse

K1753 · 依存句法分析 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

确定性依存句法树构建器，依据词性序列定位主谓根节点并将所有修饰成分挂载为无环单根依存树。

## 架构与安装

根门面 [`language_parse.k`](language_parse.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_parse;`：

```sh
k add kense-labs/k-language-parse --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_parse.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：句子词数与词性序列（含动词谓语与无动词名词短语）共 24 组状态，验证单根且无自环。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
