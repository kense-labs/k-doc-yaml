# 有限域契约验证

- 实现提交 `94c1726fd1c24c913a21f4d3740806447be85b36`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为从 kact 抽取工作流 YAML，增加键行号和重复键诊断。仅覆盖工作流子集，不作完整 YAML 规范承诺。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 56 个，为假的有 8 个。
- 输入边界为枚举两个小写单字符键各 a..h 的全部配对。重复键必须报错，其他映射保留两个值。
- 契约文件 SHA-256 为 `d90781a2c491b0b50fe92bf759e142d64c7781226cefe9862f3598a943245cb6`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if existing >= 0 { return set_err(p, st, str("duplicate key lines ", p.vals[existing].keyline, " and ", keyline)); }` 改为 `            if existing < -1 { return set_err(p, st, str("duplicate key lines ", p.vals[existing].keyline, " and ", keyline)); }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
