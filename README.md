# k-workflow-matrix

K0943 · 矩阵展开 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CI 矩阵策略展开器，计算两轴笛卡尔积并扣除排除项，在组合数超限或被完全排除时返回结构化错误。

## 架构与安装

根门面 [`workflow_matrix.k`](workflow_matrix.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_matrix;`：

```sh
k add kense-labs/k-workflow-matrix --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_matrix.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：轴维度 0..4、排除计数与最大作业配额共 36 组矩阵展开验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
