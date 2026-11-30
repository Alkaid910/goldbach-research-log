# 05 · Farey 末段 45% 筛上界（`88a1aa9c`）

**任务：** `L-goldbach-cut-88a1aa9c0ef9ce0dd663f452`（903 分，Farey 反元筛末段）。  
**本轮状态：** 已领取、分析、按 `missing_lemma` 释放。  
**结论：** 尖锐渐近筛上界，未见已验证证明（❌）。

## 题目（自然语言）

对充分大的偶数 \(n\)，在中央窗口
\[
I_n=\left[\frac{n+2}{3},\ \frac{2n}{3}\right]
\]
里，取“候选集”
\[
C_n=\{x\in I_n:\ n^{1/3}<\minFac(x),\ 
\minFac(x)\text{ 是素数},\ x/\minFac(x)\text{ 是素数}\}.
\]
也就是说 \(C_n\) 中的数是两个素数的乘积，且最小素因子大于 \(n^{1/3}\)。

设 \(V(n)\) 是筛体积
\[
V(n)=|I_n|\cdot\frac{\varphi(n)}{n}
\prod_{\substack{p\le\sqrt n\\ p\nmid n}}\left(1-\frac2p\right).
\]
题目断言：满足
\[
x\in C_n,\quad n-x\in C_n,\quad x\text{ 与 }n-x\text{ 都不是完全平方}
\]
的 \(x\) 的个数至多为
\[
\frac{45}{100}\,V(n).
\]

## 为什么 45% 是“尖锐”的

同一条路线（`farey-inverse-sieve`）的 README 写明：

> The terminal product relative to the cube-root product therefore tends to \(4/9\).
> This determines the limiting allowance for HD-8015.
> Bounding the actual late first-hit count on that scale remains open.

也就是说，真实计数的渐近系数是
\[
\frac49\approx0.4444\ldots,
\]
而题目要求的上界是 \(0.45\)，只留了约 \(0.006\) 的余量。它不是“随便估一个粗上界”，
而是一个**尖锐的渐近筛估计**；低于 \(4/9\) 的常数会变成假命题。

## 与已证模块的关系

题目的推荐 imports 是：

- `Conjectures.Goldbach.FareyLateFirstHitFactorSwitch`
- `Conjectures.Goldbach.FareyLatePrimeSquareLoss`

它们是同路线中“因子切换”和“素数平方损失”的已验证模块，但都不是本 45% 上界的证明。
站内没有模块直接给出该上界；路线 README 也把 late first-hit count 标为 open。

## 结论

- 45% 上界本身 ❌；真实极限 \(4/9\) 是纸笔/文献结论 🟧。
- 这道题不是一轮能闭合的；已按 `missing_lemma` 释放。
