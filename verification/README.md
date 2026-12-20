# 有限域契约验证

- 实现提交 `795b554b8ce6af4ff121ae639dbf1e00bf060184`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为RFC 6570 URI 模板展开器，支持简单展开 {var}、保留展开 {+var}、路径段 {/var} 与百分号编码，拒绝未闭合花括号与非法操作符。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 6 个，为假的有 10 个。
- 输入边界为覆盖简单/路径/保留展开、空格百分号编码 (%20)、未闭合表达式与未知操作符共 32 组样本。
- 契约文件 SHA-256 为 `c67e238faf98a87b9edac6a727c4d2d33e1e0c3dd32fb041340226d1263b6eee`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if op != 0 && op != 43 && op != 47 {` 改为 `if op == 255 {` 后，第 14 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
