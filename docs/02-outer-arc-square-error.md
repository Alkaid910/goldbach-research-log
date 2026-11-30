# 02 · 远环带与带相位平方误差（ef83580 路线）

**任务：** `L-goldbach-cut-ef83580acdbf0d5466265099`（1110 分，远有理外环带 `−εn` 地板）。  
**任务台状态：** `cut_inactive`；登记的同表述任务
`L-goldbach-wide-remainder-outer-floor` 返回 `no_available_gap`。当前无法续领/提交。  
**本轮产出：** 归约链完整并 Lean 核验（✅）；最后一步“带相位平方误差单侧下界”只有
GRH 条件版本（❌ 无条件）。

## 数学对象

设 \(n\) 为偶数，
\[
Q=(\log_2(n+2))^2,\qquad U=\lfloor n^{1/3}\rfloor,\qquad H=256UQ,
\]
\[
h=Q\,n^{1/6}.
\]
以既约分数 \(a/q\) 为中心、半径 \(r\) 的“弧”指
\[
\left|t-\frac aq\right|\le \frac{r}{qn}.
\]
外环带是
\[
\mathcal O_n
=\Bigl(\bigl(A(U,H)\setminus A(Q,Q)\bigr)
\setminus\bigl(A(Q,H)\setminus A(Q,Q)\bigr)\Bigr)
\setminus A(U,h),
\]
其中 \(A(B,W)\) 表示 \(1\le q\le B\) 的弧的并。冻结命题是
\[
\forall \varepsilon>0,\ \exists N,\ \forall n\ge N,\ n\text{ 偶}\ \Rightarrow\
-\varepsilon n\le \operatorname{Re}\int_0^1
1_{\mathcal O_n}(t)\,S_n(t)^2 e(-nt)\,dt,
\]
其中 \(S_n(t)=\sum_{p\le n}(\log p)e(pt)\)。

## 已核验的分解 ✅

把 \(S=M+E\) 拆成模型项
\[
M=\frac{\mu(q)}{\varphi(q)}D_n(\beta),\qquad
D_n(\beta)=\sum_{k=0}^n e(k\beta),
\]
以及误差 \(E=S-M\)。对每个 cell 积分后求和，得到：

```text
weightedKernelSum n
  = principalShell n
  + 2 * Re (cellSum n (mixedTerm n))
  + Re (cellSum n (squareError n))
```

对应 Lean 定理：

| 定理 | 内容 | 状态 |
|---|---|---|
| `OuterArcFourier.outer_integral_eq` | 冻结积分实部 = `weightedKernelSum` | ✅ |
| `OuterArcFourier.frozen_goal_iff` | 冻结命题 ↔ `weightedKernelSum` 的 `−εn` 地板 | ✅ |
| `OuterArcPrincipal.principalShell_floor` | 主项对充分大偶数 `≥ −εn` | ✅ |
| `OuterArcMixed.eventually_mixed_bound` | `‖cellSum mixedTerm‖ ≤ εn`（甚至不要求 n 偶） | ✅ |
| `OuterArcError.eventual_square_decomposition` | 上面的三项恒等式对充分大的 n 成立 | ✅ |
| `OuterArcMixed.frozen_of_square_error_floor` | 若平方误差项 `≥ −εn`，则冻结命题成立 | ✅ |

这些定理的 `#print axioms` 都只有
`[propext, Classical.choice, Quot.sound]`。

五份研究模块：

- `OuterArcFourier.lean`（203 行）：冻结命题、傅里叶展开、非对角归约；
- `OuterArcShell.lean`（383 行）：外壳几何、Ramanujan–sinc 核、`outer_eq_shells`；
- `OuterArcPrincipal.lean`（165 行）：离散主项模型的单侧下界；
- `OuterArcError.lean`（106 行）：三项分解；
- `OuterArcMixed.lean`（104 行）：混合项 `o(n)` 与最终接回。

编译与公理复核见 [06 · 环境](06-environment.md)。

## 唯一缺口：平方误差项

需要：
\[
\forall \varepsilon>0,\ \forall^{\text{a.e.}} n,\ n\text{ 偶}\ \Rightarrow\
-\varepsilon n\le
\operatorname{Re}\bigl(\mathrm{cellSum}_n(\text{squareError})\bigr).
\]

站内最接近的已验证结果是 GRH 条件的：
`FrontierGrhMediumZones` 内部的 `eventual_cell_l2`（约第 10288 行）证明

```text
GRH → Σ_{q≤U,a} ∫_{cell} ‖S − M‖² ≤ n^(5/6) = o(n).
```

它的 `cell` 在 `q>Q` 时是半径 `H/(qn)` 的整条弧，包含本题的外环带；所以
**GRH 下** 立刻得到本题所需的平方误差地板（再乘上 `|Re z| ≤ ‖z‖`）。

## 为什么无条件 L² 不够（纸笔估算 🟧）

对固定 \(q\)，用 Parseval/大筛量级：
\[
\sum_{a\perp q}\int |E|^2 \approx \frac{n^2}{q}\cdot\frac{H}{n}
=\frac{nH}{q}.
\]
对 \(Q<q\le U\) 求和：
\[
\sum_{q=Q}^{U}\frac{nH}{q}
\approx nH\log\frac{U}{Q}
\approx n\cdot 256UQ\cdot\log n
\asymp n^{4/3}\log^3 n.
\]
目标是 \(o(n)\)，差 \(n^{1/3}\) 倍。要压掉它必须使用 Ramanujan 和/\(\mu\) 的
符号相消，即真正的符号主项估计，而不是绝对值或 L²。

## 无条件的 7/8 输入缺失

受信索引 `verified-imports.json` 中没有
`SevenEighths`、`ZeroFree`、`QuasiRH`、`LFunction` 等模块。
站内讨论：

- [#6069](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6069)：
  父题路线需要全 Dirichlet 的 7/8 无零半平面，或 Li–Liu 式的平滑主弧平方误差估计；
  OpenAI 的外部 Lean 结果（Lean 4.34.1）不在站内受信快照。
- [#6517](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/6517)：
  三区域地板的符号主项不可回避，纯 L² 差 \(n^{1/3}\)。

## 结论

- **归约层：** 完成并 Lean 核验（✅）。
- **分析层：** GRH 下已形式化（✅ 条件），无条件缺失（❌）。
- **任务状态：** 题目已关闭，无法提交；即使重开，也需要先补 7/8 无零输入。
