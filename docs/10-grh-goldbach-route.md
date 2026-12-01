# 10 · GRH 路线：dyadic shift 带的负部误差（`4d63a197`）

**任务：** `L-goldbach-cut-4d63a19702e4921661ef4543`（1056 分，当前 lease 保留）。  
**题意：** 对充分大的 \(k\)，在 \(e\in[k/4+1,k/2]\)、\(e\equiv k\pmod 2\)（即 \(3\mid 2^k-2^e\)）的子带上，
中心窗内对数权素数对之和
\[
\sum_e R(2^k-2^e)
\]
不小于模型主项
\[
\sum_e \frac{4(2^k-2^e)}{3}
-\frac{1}{10}\#\{e\}\,2^k .
\]

## 它属于哪条路线

这是 `L-goldbach-binary-shift-dyadic-band-mass` 的切题。该父题的策略是：

1. 主项下界：模型主项 \(\mathrm{main}(m)=4m/3\)（若 \(3\mid m\)）或 \(m/2\) 在带上的和足够大；
2. 负部误差：\(\sum_e (R(m_e)-\mathrm{main}(m_e))_-\) 不超过 \(\frac{1}{10}\#\{e\}2^k\)；
3. 两者相减得到正的线性平均质量。

本题就是第 2 步。它不是“存在性”问题：例外密度（`GrhGoldbachExceptionDensity`）
只保证大多数目标有表示，而这里每个 \(m_e\approx 2^k\) 的计数都必须接近主项 \(\sim 2^k\)，
单个例外就会吃掉整个 \(0.1\cdot2^k\) 预算。因此需要**逐目标的 Goldbach 计数渐近式**。

## 站内 GRH 模块能提供什么

- `FrontierGrhMediumZones`：在 GRH 下证明中模/次弧的带符号地板
  \(\mathrm{medCore}+\mathrm{medSkirt}\ge -\varepsilon n\)，以及 `eventual_cell_l2`。
- `ExplicitModeledMajorFloor`：基主弧模型的下界
  \[
  \mathrm{modeledMajor}(n)\ge n/72 \quad(n\ge 10^6,\ n\text{ 偶}),
  \]
  其中 \(\mathrm{modeledMajor}\) 是 \(\sum_{q\le Q}\) 的 Ramanujan 系数乘核质量。
- `FrontierGrhMediumZones` 内部的 `eventually_model_floor`：模型的另一条地板。

**缺口：** 题目需要主项下界约 \(>4/3\cdot m\)。站内现有的 \(n/72\) 差约 96 倍；
真实奇异级数对 \(3\mid m\) 约为
\[
\mathfrak S(m)=2C_2\prod_{p\mid m,p>2}\frac{p-1}{p-2}\ge 4C_2\approx 2.64,
\]
所以常数在数学上有很大提升空间，但 `ExplicitModeledMajorFloor` 的
`arithmetic_floor` 只证了 \(W_1/3\)，离 \(4/3\) 还差 4 倍。

## 具体下一步

1. 把 `ExplicitModeledMajorFloor.arithmetic_floor` 的常数从 \(1/3\) 提升到 \(>4/3\)。
   这等价于对 Euler 乘积
   \[
   \prod_{p\mid m}\frac{p}{p-1}\prod_{p\nmid m}\left(1-\frac{1}{(p-1)^2}\right)
   \]
   给出更好的下界，并控制 \(q>Q\) 的截断误差。
2. 把提升后的主弧下界与 `FrontierGrhMediumZones` 的 GRH 次弧地板拼成
   \(R(m)\ge \mathrm{main}(m)-o(m)\)。
3. 对 \(e\in[k/4,k/2]\) 求和，误差 \(o(2^k)\) 远小于 \(0.1\cdot2^k\) 预算。

## 现实评估

这是一条比 Mertens 更有希望的路线：不需要未形式化的 Büthe 数值验证，只需要把
站内已有的奇异级数/Euler 乘积估计做 sharp。但仍是一个多轮项目，本轮没有 submission。
## 2026-12-01 进展：主弧下界从 n/72 提到 n/4（已核验）

把 `ExplicitModeledMajorFloor.lean` 复制出来，只改了两处：

1. `hkm1` 不再只用 `kernelMass ≥ n/2`，而是用 `kernelMass_floor` 的精确形式
   `kernelMass ≥ (n+1) - n/(2Q)`（`Q = log₂(n+2)² ≥ 361`）；
2. 最终常数从 `n/72` 改为 `n/4`。

结果在 Lean 4.36.0 + Mathlib fc4f59e 下编译通过：

```text
∀ n ≥ 10^6, Even n → (n : ℝ) / 4 ≤ (modeledMajor n).re
```

`#print axioms` 只有 `[propext, Classical.choice, Quot.sound]`。
这是当前任务需要的主项下界方向上的第一个实质推进（原来 n/72，现在 n/4，18 倍）。

**还没到题目的 4m/3。** 下一步是给 `arithmetic_floor` 加 `3 ∣ n` 条件：
把素数 3 从负因子集 B 移到正因子集 G，B 的产品上界从 5/3 降到 4/3，
常数可从 1/3 提到 2/3；再配合 `kernelMass ~ n` 可到约 2n/3。
要到 4/3 还需要把 G 的 p=2,3 正因子乘性计入（需要 W(mq)/W(q) 的下界），
这是下一轮的 Lean 工作。
## 2026-12-01 第二轮：3 ∣ n 时主弧下界 n/2（已核验）

在上一轮 `n/4` 的基础上，新增了 3 可除的 `arithmetic_floor_three`：

- 把素数 3 从负因子集 \(B\) 移到正因子集 \(G\)，\(B\) 现在只含 \(\ge 5\) 的素数；
- 用 `product_tail_le`（\(\prod(1+\mathrm{bad})\le 4/3\)）替代 `product_bad_factors`（\(5/3\)），
  `negative_factors_lower_5` 给出 \(2/3\,W_d\) 的下界；
- `signed_powerset_floor_5` 保留 \(G\) 的正贡献，`arithmetic_floor_three` 得到
  \[
  \frac23 W_1 \le \sum_{q\le Q} \operatorname{coeff}_q W_q.
  \]

与精确的 `kernelMass_floor`（\(\ge (n+1)-n/(2Q)\)）组合，最终得到：

```text
∀ n ≥ 10^6, Even n → 3 ∣ n → (n : ℝ) / 2 ≤ (modeledMajor n).re
```

Lean 4.36.0 + Mathlib fc4f59e 编译通过，`#print axioms` 只有
`[propext, Classical.choice, Quot.sound]`。这是原库 `n/72` 的 36 倍。

**还差 4/3。** 下一步要把 \(p=2,3\) 的正因子乘性计入：
需要 \(W(mq)/W(q)\ge \rho\)（\(m=2,3\)，\(\rho\ge 2/3\)），
其中 \(W(q)=\operatorname{kernelMass}(\text{width }q)\)。
若 \(\rho=2/3\)，则 \((1+1)(1+1/2)\cdot 2/3 \cdot (2/3)=4/3\)，
正好接上题目主项。
## 2026-12-01 第三轮：kernel 比值引理的定量侦察

目标比值 \(W(mq)/W(q)\ge\rho\)。用 Dirichlet 核的 sinc 形式，
\[
\operatorname{kernelMass}(b)\ge (n+1)\int_{-(n+1)b}^{(n+1)b}\frac{\sin^2(\pi x)}{(\pi x)^2}dx,
\]
所以 \(b\ge1/n\) 时只需下界 \(I=\int_{-1}^1 \operatorname{sinc}^2\)。

用“区间分段 + 精确 \(\int\sin^2\)”的初等下界（第 1 段 [0,0.1] 用 Taylor，
其余 [0.1,1] 等分）：

| [0.1,1] 段数 | I 下界 | 2I | 能到的 \(\rho\) |
|---|---|---|---|
| 8 | 0.344 | 0.687 | 0.687 |
| 16 | 0.388 | 0.776 | 0.776 |
| 32 | 0.416 | 0.833 | 0.833 |

配合当前 `product_tail_le` 的 \(P=4/3\)（B 基座 \(2-P=2/3\)），
最终常数
\[
\frac23(2-P)(1+\rho)(1+\rho/2)\rho
\]
在 \(\rho=0.687\) 时只有 1.04，\(\rho=0.776\) 时 1.28，\(\rho=0.833\) 时 1.45。
所以还要同时把 \(P=4/3\) 压到约 1.2（B 基座 0.8），才能在 16 段左右过 4/3。

结论：下一步是两个并行的初等引理——
1. 更紧的 `product_tail_le`（目标 \(P\le1.2\)）；
2. 16–32 段的 sinc 积分下界（目标 \(\rho\ge0.75\)）。
两者都是有限/初等计算，但工作量是多轮。
## 2026-12-01 第四轮：更紧的 Euler 乘积（两块已核验）

目标把 `product_tail_le` 的 \(P=4/3\) 压到 \(P\le6/5=1.2\)。

**有限部分（已核验）**：对素数 \(p\le20\)，精确算出
\[
\prod_{p\in\{5,7,11,13,17,19\}}\left(1+\frac1{(p-1)^2}\right)
=\frac{30776306405}{27518828544}\approx1.11837.
\]
Lean 用 `norm_num [badFactor, Finset.prod_insert]` 直接核验。

**尾部（已核验）**：对整数 \(N\ge20\)，
\[
\prod_{n=20}^{N}\left(1+\frac1{n^2}\right)\le\frac{20}{19},
\]
证明用
\[
1+\frac1{n^2}\le\frac{n^2}{(n-1)(n+1)}
\]
和两个 telescoping 恒等式
\[
\prod_{n=20}^{N}\frac{n}{n-1}=\frac{N}{19},\qquad
\prod_{n=20}^{N}\frac{n}{n+1}=\frac{20}{N+1}.
\]
两块都在 Lean 4.36.0 下编译通过（独立文件 `TailProd.lean`）。

合并估计：
\[
1.11837\times\frac{20}{19}\approx1.17723<\frac65.
\]

**剩余**：把“素数 \(\to\) 整数 \(p-1\)”的像集/子集装配写进 `EMF.lean`，
替换 `negative_factors_lower_5` 的 \(4/3\) 为 \(6/5\)。这一步是有限集合操作，下一轮完成。
## 2026-12-01 第五轮：3 ∣ n 的主弧下界到 3n/4（已核验）

这一轮把上一轮的两块 Euler 乘积装配进了 `EMF.lean`：

- `product_tail_le_sharp`：对素数 \(p\ge5\)，
  \[
  \prod_p\left(1+\frac1{(p-1)^2}\right)\le\frac65,
  \]
  证明按 \(p\le20\)（精确有限积 \(30776306405/27518828544\)）和 \(p>20\)
  （映到整数 \(p-1\ge20\)，用 \(20/19\) 尾部）拆分；
- `negative_factors_lower_5` 的常数从 \(2/3\) 提到 \(4/5\)；
- `arithmetic_floor_three` 得到 \(\frac45 W_1\le\sum \mathrm{coeff}_q W_q\)；
- 与精确 `kernelMass_floor` 组合，最终：

```text
∀ n ≥ 10^6, Even n → 3 ∣ n → 3 / 4 * ↑n ≤ (modeledMajor n).re
```

Lean 4.36.0 + Mathlib fc4f59e 编译通过，`#print axioms` 只有
`[propext, Classical.choice, Quot.sound]`。这是原库 `n/72` 的 **54 倍**。

**下一步**：sinc 比值 \(W(mq)/W(q)\ge\rho\)。现在 \(P=6/5\)，
若 \(\rho=0.75\)，最终常数
\[
\frac23\cdot\frac45\cdot(1+\rho)(1+\rho/2)\cdot\rho
\]
（更准确地说，B 基座已是 \(2-P=4/5\)）在 \(\rho=0.75\) 时约 \(1.44>4/3\)，
所以 sinc 积分只需 16 段左右的下界 \(I\ge0.75\)。
## 2026-12-01 主弧闭合：4n/3 下界（已核验）

最终装配完成，Lean 4.36.0 + Mathlib fc4f59e 编译通过：

```text
∀ n ≥ 10^6, Even n → 3 ∣ n →
  (4 / 3 : ℝ) * (n : ℝ) ≤ (modeledMajor n).re
```

`#print axioms` 只有 `[propext, Classical.choice, Quot.sound]`。

装配分两层：

1. `arithmetic_floor_seventeen_tenths`：
   用 `signed_powerset_floor_two_three` 得
   \(\frac45(1+\frac34+\frac12\cdot\frac34)W_1=\frac{17}{10}W_1\)
   的下界，再用 `powerset_sum_le_union` 和 `reindex_denominators` 换回
   \(\sum_{q\le Q}\mathrm{coeff}_q W_q\)。
2. `kmass_floor_four_thirds`：
   用 `ratio_two`、`ratio_three` 提供权重比，`kmass_floor_q` 给出
   \(W_1\ge\frac45 n\)，于是
   \[\frac{17}{10}\cdot\frac45 n=\frac{34}{25}n>\frac43 n.\]

**主弧子目标到此闭合。** 整道题剩余的是次弧/深弧、中心窗限制和最终求和，不是主弧常数。
