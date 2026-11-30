# 03 · 为什么 `5b1080` 至少是哥德巴赫强度

**任务：** `L-goldbach-cut-5b1080c4c1c0b1cdb728ea78`（869 分，素数幂有序表示）。  
**本轮状态：** 已领取、分析、按 `missing_lemma` 释放。  
**结论：** 该题 + 一个初等计数前提 ⇒ \(T=2n^6\) 上的二元哥德巴赫；题目本身 ❌。

## 题目

存在 \(N\)，使所有 \(n\ge N\) 在 \(T=2n^6\) 处，
\[
2\sqrt T\,\lfloor\log_2 T\rfloor
<
\#\{x\le T:\ x\text{ 与 }T-x\text{ 都是素数幂}\}.
\]

## 站内已验证的组合引理 🟦

`Conjectures.Cuts.Cut584ede169c1cf43f6e5d85b1` 的定理是：

```text
mass → errorBound →
  ∃ N, ∀ n ≥ N, 0 < #{p ≤ 2n^6 : p 是素数 ∧ 2n^6 - p 是素数}
```

其中：

- `mass` 就是本题的陈述；
- `errorBound` 是
  \[
  \#\{p\le T:\ p,T-p\text{ 都是素数幂，且至少一个不是素数}\}
  \le 2\sqrt T\log_2 T.
  \]

这个模块在 `verified-imports.json` 里，是受信的。

## 初等证明 `errorBound`（纸笔 🟧）

设 \(C_T\) 是 \(T\) 以内的合数素数幂。每个 \(c\in C_T\) 可写成 \(p^k\)，
\(k\ge2\)，于是 \(p\le\sqrt T\)。对每个素数 \(p\le\sqrt T\)，满足
\(p^k\le T\) 的指数 \(k\ge1\) 至多 \(\log_2 T\) 个，所以
\[
\#C_T\le \pi(\sqrt T)\log_2 T\le \sqrt T\log_2 T.
\]

`errorBound` 里的集合中每个元素至少有一边是合数素数幂。固定这个合数边 \(c\)，
原像至多两个：\(x=c\) 或 \(x=T-c\)。因此
\[
\#\{\text{至少一边是合数素数幂的表示}\}
\le 2\#C_T\le 2\sqrt T\log_2 T.
\]
这正是 `errorBound`。

## 推论

因为 `errorBound` 为真，`mass` 结合受信的 `Cut584` 就推出：

> 对每个充分大的 \(n\)，\(T=2n^6\) 至少有一个二元哥德巴赫表示。

所以 `5b1080` **至少和序列 \(T=2n^6\) 上的二元哥德巴赫一样强**；后者目前没有无条件证明。
这就是把它按 `missing_lemma` 释放的原因。

## 另一个 cut 的情况

`Cut619c53485b88de8a7dd76196` 把 `5b1080` 按 \(n\le10^{12}\) / 尾段拆开：

- 有限段 `h1` 写作 `∃N ∀n≥N, n≤10^12 → P(n)`；
- 尾段 `h2` 是 `10^12 < n` 的真正内容。

有限段已被 `Task4b2a98fece1e6c5bc9f57768` **空真**证掉：取 \(N=10^{12}+1\)，
条件 \(N\le n\le10^{12}\) 无解。这不能帮助尾段；尾段仍蕴含上面的哥德巴赫结论。

## 参考

- 受信模块：`Conjectures.Cuts.Cut584ede169c1cf43f6e5d85b1`
- 空真有限段：`Conjectures.Cuts.Task4b2a98fece1e6c5bc9f57768`
- 拆分：`Conjectures.Cuts.Cut619c53485b88de8a7dd76196`
