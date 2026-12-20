# 有限域契约验证

- 实现提交 `a81d5ff24a62e176a677657d443c32c1a6b71822`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 一阶递归 IIR 低通滤波器，以千分比平滑系数 alpha 递归更新状态并拒绝不稳定极点(|1-alpha|>=1)。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 6 个，为假的有 4 个。
- 输入边界为滤波系数 alpha(-10..1100)与阶跃/静音样本共 24 组 IIR 验证。
- 契约文件 SHA-256 为 `b629aa3a2529519bb8cfd2bde96080d3a2d95d88a045ce9906a244b47e42ca5f`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if alpha_milli <= 0 || alpha_milli > 1000 {` 改为 `    if alpha_milli <= 0 || alpha_milli > 1500 {` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
