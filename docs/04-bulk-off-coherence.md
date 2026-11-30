# 04 · `c1ee253b` 与 `bulk-off-coherence`

**任务：** `L-goldbach-cut-c1ee253ba10fa2e0fe11b059`（844 分，“把裁剪后的余项换成相位超出的正部后，单侧下界仍成立”）。  
**本轮状态：** 已领取、分析、按 `missing_lemma` 释放。  
**结论：** 它等价于已登记的开放题 `L-goldbach-bulk-off-coherence`（❌）。

## 符号

在 `minor-truncation` 路线里：

- \(S_n^{\text{high}}\) 是三次截断后的高段素数和；
- \(K_n(t)\) 是倍频余弦包络：
  \[
  K_n(t)=\frac1L\sum_{j<L}\cos(2\pi\,2^{j+1}t),
  \quad L=\max(1,\lfloor\log_2 n/2\rfloor);
  \]
- 阈值
  \[
  \tau_n=\frac{1}{2304(1+\log^2 n)}.
  \]

定义
\[
\text{small}_n(t)=\max\bigl(-\tau_n,\ \min(\tau_n,\ 1-K_n(t))\bigr),
\]
\[
\text{rest}_n(t)=1-K_n(t)-\text{small}_n(t).
\]

## 逐点恒等式 ✅

因为 \(K_n(t)\) 是余弦的平均，所以 \(K_n(t)\le1\)，即 \(1-K_n(t)\ge0\)。
于是：

- 若 \(1-K_n\ge\tau_n\)，则 `small` \(=\tau_n\)，`rest` \(=1-K_n-\tau_n\)；
- 若 \(0\le1-K_n<\tau_n\)，则 `small` \(=1-K_n\)，`rest` \(=0\)。

两种情况合起来：
\[
\boxed{\ \text{rest}_n(t)=\max\bigl(0,\ 1-K_n(t)-\tau_n\bigr)\ }.
\]

这个恒等式已经由受信模块
`Conjectures.Cuts.Taskec12cb4558cf34f866ffdd89` 核验（39 行）。
它的证明只用 `Real.cos_le_one` 和一次 `le_total` 分类，没有任何解析估计。

## 等价关系

`c1ee253b` 的结论是对
\[
\max\bigl(0,1-K_n(t)-\tau_n\bigr)
\]
的带符号积分单侧下界。由上面的恒等式，它逐字等于对 `rest_n(t)` 的下界，
也就是已登记开放题 **`L-goldbach-bulk-off-coherence`**：

> 开放：控制相位偏差超过阈值处的带符号余项。

## 它为什么不是“换一个权重”那么简单

- `BulkClippedDefectCap`（受信 🟦）证明的是
  \[
  |J_n(\text{small}_n)|\le n/1152,
  \]
  即裁剪小项的**绝对值**控制；这来自 \(|small|\le\tau_n\) 和 L² 能量，纯量级。
- `BulkOffCoherenceTransfer`（受信 🟦）是一个**归约**：
  它把
  \[
  J_n(\text{rest}_n)\ge -n/1152
  \]
  和上面的绝对值界组合，推出
  \[
  J_n(1-K_n)\ge -n/576.
  \]
  它把 `rest` 的下界当作**前提**，并不证明它。

## 站内记录

- 讨论 [#5445](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/5445)
  已经把 `bulk-off-coherence` 归约到三条前提（谱替换 L² 误差、正共振带 Λ 能量、
  去折点 Λ 去相干地板），其中至少两条仍是开放输入。
- 讨论 [#5460](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/5460)
  明确记录：扫描了 2304 条零前提定理，没有一条能推出这个 `rest` 地板。

## 结论

`c1ee253b` 不是新的可证引理，而是开放题 `bulk-off-coherence` 的一个逐字重命名。
`K≤1` 的恒等式是 ✅，但地板本身 ❌。
