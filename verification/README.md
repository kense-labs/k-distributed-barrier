# 有限域契约验证

- 实现提交 `48136a9e1d76ae449138ffbb6e5689699d384942`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为分布式 N 方幂等屏障，记录各节点到达位图并去重重复消息，仅在全部参与方到达后放行屏障。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 24 个，为假的有 8 个。
- 输入边界为参与方数 2..3、已有到达掩码 0..7 与新到达节点 0..3 共 36 组屏障同步。
- 契约文件 SHA-256 为 `b83f5bdce1e3729a660a47321dd43fe949758929bd3d4faa28cd249154ea64a6`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let released = cnt == b.parties;` 改为 `    let released = cnt >= (b.parties - 1);` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
