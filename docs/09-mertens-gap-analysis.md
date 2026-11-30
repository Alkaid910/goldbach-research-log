# 09 · Mertens 尾项的缺口：为什么现有受信/本地模块还不够

**日期：** 2026-12-01 上午。  
**任务状态：** `f76b5d` lease 仍为 `working`（任务台已恢复）。  
**结论：** 仍缺 Büthe 2018 的显式 θ 界；本仓库/站内现有替代输入都达不到题目常数。

## 受信索引复查

2026-12-01 重新拉取 `verified-imports.json`：共 6342 个模块（比昨天多 109 个）。
搜索 `Buthe`、`BKLNW`、`Broadbent`、`Axler`、`MertensTail`、`ZeroFree` 均为 0。
与 Mertens 相关的仍只有：

- `MertensAbelBridge`
- `MertensSmallRangeCert`
- `SieveMertensDensity`（另一猜想）

所以任务 `MertensTailJs32` 所需的三个显式数值输入仍然没有受信模块。

## 本地 Migrated 项目里有什么

`lean/Migrated/calr3/ternary-goldbach/TernaryGoldbach/Prelim/PsiHelfgott.lean`
（Helfgott 的显式 ψ 界）给出：

1. `|ψ(x) − x| ≤ 0.8√x` 在 `[1500, 10^10]`（`PsiFinite` 证书）；
2. `|ψ(x) − x| < 0.00020211·x` 对 `x > e^23`（Rosser–Schoenfeld，在已验证到高度
   `1894438.5122` 的 RH 下）；
3. `ψ(y) ≤ 1.0004·y` 对 `y ≥ 2.5·10^7`。

这些界**不够**：

- 第 2 条的相对误差 `2.02e-4` 经 Abel 桥传到倒数和约为 `2e-4` 量级；
  本题在 `x = e^23` 允许的误差是 `6.836e-6/23 ≈ 3e-7`，差约 700 倍。
- 第 1 条在 `x = 10^10` 给出的倒数和误差约 `1.6/√x = 1.6e-5`；
  本题在 `x = 10^10` 允许 `6.8e-6/23 ≈ 3e-7`，仍差约 50 倍。
- 即使外推到 `x = 10^12`，第 1 条量级约 `1.6e-6`，本题允许 `2.5e-7`，仍差约 6 倍。

而且 `Migrated.*` 模块**不在导入白名单**：`outside-guard.mjs` 只允许 Mathlib、
任务 `imports` 中的受信模块，以及 GRH 包的 `Main`、`Statements`、`Lib.*`、`New.*`。
所以不能直接 `import TernaryGoldbach.Prelim.PsiHelfgott`；复制其证明也因常数不足而无用。

## 还缺什么

题目需要的 Büthe 界是

```lean
∀ x, 10^12 ≤ x → x ≤ 10^19 →
  0.05 * Real.sqrt x < x - Chebyshev.theta x ∧
  x - Chebyshev.theta x ≤ 1.95 * Real.sqrt x
```

它比 Helfgott 的 `0.8√x`（只到 `10^10`）和 `2.02e-4·x`（更大范围）都强得多，
因为它是针对 `[10^12,10^19]` 的**有限数值验证**，不是渐近估计。

## 剩下的可行路线

1. 形式化 Büthe 2018 的 `[10^12,10^19]` 有限验证（多周；需显式公式 + 零点验证）；
2. 找到/移植一个受信的 BKLNW 2021 Table 8 模块（覆盖 `e^40` 以上；仍需 `[10^12,e^40]`）；
3. 把 BKLNW 的 `b=28..40` 行也形式化，覆盖 `[10^12,e^40]`，从而完全绕开 Büthe
   （若这些行的 ε 足够小；需查原表）；
4. 若站内新增了 Büthe/BKLNW/Axler 的受信模块，直接装配现有 cut 树。

当前没有一条能在本轮内完成；lease 保留，继续按路线 3 侦察。
