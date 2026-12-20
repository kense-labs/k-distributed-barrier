# k-distributed-barrier

K0793 · 分布式屏障 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分布式 N 方幂等屏障，记录各节点到达位图并去重重复消息，仅在全部参与方到达后放行屏障。

## 架构与安装

根门面 [`distributed_barrier.k`](distributed_barrier.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_barrier;`：

```sh
k add kense-labs/k-distributed-barrier --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_barrier.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：参与方数 2..3、已有到达掩码 0..7 与新到达节点 0..3 共 36 组屏障同步。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
