# 11 · 任务 `L-goldbach-cut-4d63a197…` 总结：主弧完成与中心窗疑点

## 1. 题目

这是 `L-goldbach-binary-shift-dyadic-band-mass` 的一个切题。记
\[
R(m)=\sum_{\substack{p+q=m\\ m/3\le p,q\le 2m/3}}\log p\log q
\]
为中心窗内的对数权素数对计数。题目要求：对充分大的 \(k\)，在
\[
e\in[k/4+1,k/2],\qquad e\equiv k\pmod 2
\]
的子带上（等价于 \(3\mid 2^k-2^e\)），证明
\[
\sum_e R(2^k-2^e)
\;\ge\;
\sum_e \frac{4(2^k-2^e)}{3}
-\frac{1}{10}\,\#\{e\}\,2^k .
\]

## 2. 已完成：主弧 \(4n/3\)（Lean 核验）

定理（本地研究文件 `gb-research/emf/EMF.lean`）：

```text
Conjectures.Goldbach.ExplicitModeledMajorFloorFourThirds :
  ∀ n ≥ 10^6, Even n → 3 ∣ n →
    (4 / 3 : ℝ) * (n : ℝ) ≤ (modeledMajor n).re
```

- 工具链：Lean 4.36.0 + Mathlib `fc4f59e`；
- 编译：`lean -o EMF.olean EMF.lean`，`exit 0`；
- `#print axioms`：`[propext, Classical.choice, Quot.sound]`；
- 原库 `ExplicitModeledMajorFloor` 的常数是 `n/72`，这里提升到 `4n/3`（96 倍）。

关键链条：

1. `kernelMass_full`：\(\int_{-1/2}^{1/2}\|K_N\|^2=N+1\)；
2. `kmass_floor_q`：\(W(q)\ge (n+1)-qn/(2Q)\)，\(Q=(\log_2(n+2))^2\)；
3. `ratio_two`、`ratio_three`：\(W(2),W(3)\ge \frac34 W(1)\)；
4. `signed_powerset_floor_two`、`signed_powerset_floor_two_three`：
   \[
   \frac45\left(1+\frac34+\frac12\cdot\frac34\right)W(1)
   =\frac{17}{10}W(1);
   \]
5. `powerset_sum_le_union`、`reindex_denominators`：把子集和换回
   \(\sum_{q\le Q}\operatorname{coeff}_q W_q\)；
6. `kmass_floor_q` 的 \(q=1\) 情形给 \(W(1)\ge\frac45 n\)，于是
   \[
   \frac{17}{10}\cdot\frac45 n=\frac{34}{25}n>\frac43 n.
   \]

## 3. 疑点：题目把“全窗主项”用到了“中心窗”

题目的 LHS 是**中心窗** \(p,q\in[m/3,2m/3]\)，而 RHS 的 \(4m/3\) 来自**全窗**奇异级数下界。

Hardy–Littlewood 模型：

\[
G(m)=\sum_{p+q=m}\log p\log q\approx \mathfrak S(m)m,
\qquad
\mathfrak S(m)=2C_2\prod_{p\mid m,p>2}\frac{p-1}{p-2}.
\]

中心窗只占全窗长度约 \(1/3\)，因此模型预测

\[
R(m)\approx \frac{\mathfrak S(m)}{3}m.
\]

对 \(3\mid m\)，\(\mathfrak S(m)\ge 2.64\)，所以中心窗主项约 \(0.88m\)，**低于** \(4m/3\)。

题目右边减去 \(0.1N\) 后，要求平均
\[
\frac{\mathfrak S}{3}\ge \frac43-\frac1{10}=\frac{37}{30}=1.2333.
\]

在子带 \(e\in[k/4,k/2]\)、\(e\equiv k\pmod2\)、\(m=2^k-2^e\) 上数值计算平均 \(\mathfrak S/3\)
（试除到 \(10^6\)；大素数因子贡献 \(<10^{-5}\)）：

| \(k\) | 平均 \(\mathfrak S/3\) |
|---|---|
| 40 | 1.214 |
| 60 | 1.222 |
| 80 | 1.202 |
| 100 | 1.211 |
| 200 | 1.229 |
| 240 | 1.225 |
| 280 | 1.232 |
| 320 | 1.220 |
| 360 | 1.234 |
| 400 | 1.221 |

平均约 **1.22–1.234**，整体低于 **1.2333**；模型误差 \(O(N/\log^2N)\) 比这个缺口小两个数量级。
因此这道题的冻结陈述**很可能为假**：它把全窗主项 \(4m/3\) 当成了中心窗的下界。

**这与哥德巴赫猜想无关。** 哥德巴赫只要求 \(R(m)\ge 1\)；中心窗模型 \(0.88m\) 仍然是正的，
远大于 1。出错的是“定量下界提得太高”，不是“没有素数对”。

## 4. 困难与未完成

- 站内没有完整的 GRH Goldbach 计数/中心窗定理；
  `FrontierGrhMediumZones` 只控 `medCore+medSkirt`，`deepMinor` 地板仍是 open；
- 即使主弧 \(4n/3\) 已证，中心窗需要独立的整圆/窗口计数，不能把全窗模型直接搬到窗口；
- Lean 装配中遇到过 `⊢ 2 - 1 = 1` 的 side goal，来源是
  `localCoefficient 2 n` 的化简；用 `norm_num [localCoefficient, h2n]` 修复。

## 5. 状态

- **主弧：完成**（`4n/3` 已核验，可作为独立研究结果复用）。
- **整题：未提交**；冻结陈述很可能为假，继续证明可能是在证假命题。
- Lease：`L-goldbach-cut-4d63a19702e4921661ef4543` 已于 2026-12-01 释放，原因 `statement_seems_false`（中心窗主项疑点，见第 3 节）。
- 公开仓库只放数学描述和定理名；完整 Lean 研究文件在本地 `gb-research/emf/EMF.lean`。

## 6. 复现

```bash
cd gb-research/emf
export LEAN=.../lean
export LEAN_PATH="$(cat /tmp/leanpath.txt)"
lean -o EMF.olean EMF.lean
# 然后 #print axioms Conjectures.Goldbach.ExplicitModeledMajorFloorFourThirds
```
