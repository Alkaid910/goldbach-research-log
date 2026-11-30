# 01 · 当前任务：Mertens 尾项（`L-goldbach-cut-f76b5d…`）

**任务台状态：** 已领取（lease 保留），未提交。  
**题目性质：** 已发表定理（Johnston–Starichkova, arXiv:2208.01229, Lemma 3.2），不是开放猜想。  
**当前判定：** 归约链在站内基本齐全（🟨），但最关键的显式数值输入尚未形式化（❌）。

## 要证的数学命题

对
\[
M_0=\gamma+\sum_{p}\left(\log(1-1/p)+1/p\right)=0.261497\ldots
\]
证明：对每个实数 \(x>10^{12}\)，
\[
\log\log x+M_0-\frac{2.964\cdot10^{-6}}{\log x}
\;\le\; \sum_{p<x}\frac1p \;\le\;
\log\log x+M_0+\frac{6.836\cdot10^{-6}}{\log x}.
\]

论文里这是 Lemma 3.2；它是无条件结果，证明用 Abel 求和 + 显式素数计数界。

## 站内已经核验的部件

### 1. Abel 求和桥 🟦

`Conjectures.Goldbach.MertensAbelBridge`：
若 \(|\theta(t)-t|\le E(t)\) 在 \([x_0,x]\) 上成立，则两个倒数和之差
\[
\sum_{x_0<p\le x}\frac1p-\bigl(\log\log x-\log\log x_0\bigr)
\]
的误差由
\[
\frac{E(x)}{x\log x}+\frac{E(x_0)}{x_0\log x_0}
+\int_{x_0}^{x} E(t)\frac{\log t+1}{t^2\log^2 t}\,dt
\]
控制。这是整条路线的核心工具。

### 2. 小范围有限证书 🟦

`Conjectures.Goldbach.MertensSmallRangeCert`：
- \(0.261497\le M_0\le 0.261498\)；
- 对 \(2\le x\le e^{10}\)，给出与 Lemma 3.2 一致的两侧界。

它是有限网格 + 数值证书，已核验。

### 3. ψ 与 θ 的差 🟦

`Conjectures.Goldbach.ExplicitPsiSubTheta`：
\[
0\le \psi(x)-\theta(x)\le (\log 4)\sqrt x+2x^{1/3}\log x .
\]
这把 ψ 的显式界转成 θ 的显式界。

### 4. 分带 cut 🟨

站内把尾项拆成多个已验证的**条件归约**：

| 模块 | 覆盖范围 | 结论 |
|---|---|---|
| `Cutcbd995ca…` | \(10^{12}<x\le e^{100}\) | 上界 \(+\,6.836\cdot10^{-6}/\log x\) |
| `Cute683ce7a…` | \(10^{12}<x,\ \log x\le136\) | 两侧界（残段） |
| `Cut5b21eef6…` | \(10^{13}<x\le10^{15}\) | 上界 |
| `Cut59f9e7de…` | \(10^{15}<x\le10^{19}\) | 上界 |
| `Cut6a089918…` | \(10^{17}\le x\le10^{19}\) | 上界 |
| `Cut71186b12…` | 整数网格 \(n>10^{15}\) | 下界 |

这些模块都是 `前提 ⇒ 结论` 的 Lean 定理；它们**不证明前提**。

## 真正的缺口：Büthe 的显式 θ 界

上面这些 cut 的前提里，反复出现同一条：

```lean
∀ x, 10^12 ≤ x → x ≤ 10^19 →
  0.05 * Real.sqrt x < x - Chebyshev.theta x ∧
  x - Chebyshev.theta x ≤ 1.95 * Real.sqrt x
```

这来自 Büthe, *An analytic method for bounding ψ(x)*,
Math. Comp. 87 (2018), Theorem 2（论文 Lemma 3.2 的证明里明确引用，
并说明原文下界从 1427 起算的原因）。

**站内没有已验证模块证明它。** 最接近的是 `Task631e1ebb…`：
2455 行、约 1.5 MB 的 ψ 有限证书，只覆盖 `[10^6, 1018504]`。
Büthe 的 `[10^12, 10^19]` 是同类有限验证，但规模大十几个数量级。

BKLNW 2021 的 ψ 界（`|ψ(x)-x| < 1.93378e-8 x` 等）和 Axler 2018 的倒数和上界
同样只有 cut 前提，没有已验证证明。

## 论文的证明结构（纸笔）

Johnston–Starichkova Lemma 3.2 的证明：

1. 用 `[BJV22, Lemma 17]` 的 Abel 求和恒等式，把
   \(\sum_{p\le x}1/p-\log\log x-M_0\) 写成
   \(\theta\) 误差的边界项 + 积分项。
2. 在 \(10^{12}<x\le10^{19}\) 用 Büthe 的
   \(x-\theta(x)\le1.95\sqrt x\) 控制积分。
3. 在 \(10^{19}<x\le e^{200}\) 用 BKLNW 2021 的 \(|ψ(x)-x|<\varepsilon x\)。
4. 在 \(x>e^{200}\) 用 Axler 2018 的倒数和上界作端点。
5. 数值计算 \(\mathrm{li}(1/\sqrt x)\) 等项，得到常数
   \(2.964\cdot10^{-6}\) 和 \(6.836\cdot10^{-6}\)。

## 要完成它需要什么

- **最小路径：** 把 Büthe 2018 的 `[10^12,10^19]` 显式 θ 界形式化。这是一个
  大规模的有限素数计数验证，站内的 `Task631e1ebb` 只做了 `[10^6,1.02×10^6]`
  这一小段，可作为工程模板，但工作量是多周级别。
- **替代路径：** 找到/移植一个受信的 Büthe、BKLNW 或等价显式界模块。
- **不可能路径：** 用 GRH 粗界替代。Schoenfeld 的
  `|ψ(x)-x| ≤ √x log²x/(8π)` 在 \(x=10^{12}\) 给出的倒数和误差约为
  \(3\times10^{-6}\)，而本题允许的误差是
  \(6.836\times10^{-6}/\log x\approx2.5\times10^{-7}\)，差约一个数量级；
  粗 GRH 界不够。

## 参考

- D. R. Johnston, V. V. Starichkova, *Some explicit results on the sum of a prime
  and an almost prime*, arXiv:2208.01229v3, Lemma 3.2.
- J. Büthe, *An analytic method for bounding ψ(x)*, Math. Comp. 87 (2018), 1991–2009.
- Broadbent–Kadiri–Lumley–Ng–Wilk, Math. Comp. 90 (2021), 2281–2315, Appendix B.1.
- Axler, *New estimates for some functions defined over primes*, Integers 18 (2018), A52.
