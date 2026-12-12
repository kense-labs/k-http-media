# 有限域契约验证

- 实现提交 `ea72b08fd6cf708c0c0a1b7975f4b55c786cef49`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为根据已解码文件名及二进制前缀选择媒体类型。支持 tgz、YAML、JSON、WASM 等常用后缀和六类二进制特征，严格模式拒绝已知冲突，其余未知内容回退为 application/octet-stream。未验证文件内容完整性或浏览器行为。
- [独立判据及枚举](model.k) 生成 112 个观察值，期望为真的有 89 个，为假的有 23 个。
- 输入边界为八种文件名、七种正文前缀和两种冲突策略，按独立类型表核对结果和错误保留。另测多重扩展名、空正文、控制字符、WASM 及未知 HTML 内容。
- 契约文件 SHA-256 为 `d68fa055555f6aaa010757bb601515e4fe24394ebc833986ca3727a17effbe57`。

## 结果

```text
states: 223 generated, 112 distinct, 0 left on queue, depth 2
actions (times enabled): Done=111 Evaluate=111
VERDICT: PASS
states: 225 generated, 113 distinct, 0 left on queue, depth 2
actions (times enabled): Done=112 Evaluate=112
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `known != magic` 改为 `known == magic` 后，第 3 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
