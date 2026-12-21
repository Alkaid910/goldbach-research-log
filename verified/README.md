# Goldbach 研究台的 Lean 证明与积分记录

在 [Goldbach 研究台](https://www.goldbach.tech/) 完成了 10 道普通题，共获得 **533 分**。表中只计这些题的核验得分，不含时长奖励。使用 Codex 和 GPT-6 编写，Lean 4.36.0 核验。

| 问题 | 核验得分 | 本仓库源码 | 上游公开记录 |
|---|---:|---|---|
| 怎样在纸带上做降序试除？ | 22 | [TmShiftedTrialCore](lean/Conjectures/Goldbach/TmShiftedTrialCore.lean) | [c60b179](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c60b17955e68965e08df3a65595a3aac71e3591b) |
| 把一个格子拉宽，机器还能按原路线走吗？ | 20 | [TmSweepExpansion](lean/Conjectures/Goldbach/TmSweepExpansion.lean) | [6913a00](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6913a00edd2a11e5f95e27b768232bf7dfe5e819) |
| 为什么只需检查七种控制模板？ | 21 | [TmSevenControlTemplates](lean/Conjectures/Goldbach/TmSevenControlTemplates.lean) | [dbac167](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/dbac1675f53e3487395e926665224c71d38fe156) |
| 五次中心差分的大小由哪些步长控制？ | 130 | [RoughSharpFifthCenteredDifferenceBounds](lean/Conjectures/Goldbach/RoughSharpFifthCenteredDifferenceBounds.lean) | [496b8ef](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/496b8efa2174133f985422c97e48e5496731d122) |
| 最多能区分多少个延迟目标？ | 20 | [TmDelayedCutTargetCapacity](lean/Conjectures/Goldbach/TmDelayedCutTargetCapacity.lean) | [ee45469](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ee454692fb8c330f768fad7a1e91b607bf4f50c5) |
| 内存和返回次数如何共同限制容量？ | 25 | [TmAdaptiveMemoryReturnBudget](lean/Conjectures/Goldbach/TmAdaptiveMemoryReturnBudget.lean) | [a830211](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/a8302112bcb64d9c05d4c2585959f4c3b1510a84) |
| 特征乘积固定时，Jacobi 和怎样收缩？ | 131 | [RoughJacobiSumContractionAtFixedProduct](lean/Conjectures/Goldbach/RoughJacobiSumContractionAtFixedProduct.lean) | [8123a18](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/8123a183e7f11944eb6072095c1b5e9ee7bad1b2) |
| 擦除右侧纸带至少要走多少步？ | 21 | [TmErasedCutCost](lean/Conjectures/Goldbach/TmErasedCutCost.lean) | [1037966](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/103796693e322d894a105d07e8721092779fac04) |
| 两条计算轨迹何时相遇？ | 22 | [TmOrbitIntersection](lean/Conjectures/Goldbach/TmOrbitIntersection.lean) | [f07eac5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f07eac5fff7579a408e95cc191ada69b69304252) |
| 同一个素数倒数差能有多少种表示？ | 121 | [RoughEnergyOfScaledPrimeReciprocalDifferences](lean/Conjectures/Goldbach/RoughEnergyOfScaledPrimeReciprocalDifferences.lean) | [7010fc0](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/7010fc0ff1092de70d3cbfc7bf22bc26cba3d3bc) |

前三题研究怎样用有限状态的机器处理任意长度的输入。第一题给出判素子程序的交接条件。第二、三题说明在什么条件下可以把短纸带上的一次运行推广到长纸带，以及哪些短纸带值得检查。要得到完整的机器，还需构造并验证控制器。第四题研究筛法中出现的差分估计。第五、六题研究纸带上信息传递的上限。第七题把筛法里的一类特征求和化简。第八、九题分别研究擦除记录的代价与计算轨迹的相遇条件。第十题估计同一个有理数能由多少组素数倒数差表示。这些结果是研究台上的子问题，整数哥德巴赫猜想仍未解决。

## 1 · 降序试除

把第 $0$ 到第 $n$ 格全部写成 1，第 $n+1$ 格写成 0。机器从状态 14、第 0 格出发。对每个 $n\geq 1$，证明给出至多 $16(n+1)^3$ 步的运行，并精确描述交接时的状态、读头和纸带。

| 输入 | 交接状态 | 读头位置 |
|---|---:|---|
| $n=1$ | 4 | 第 2 格 |
| $n$ 为素数 | 14 | 第 $n+2$ 格 |
| $n$ 为合数 | 2 | 第 $n-n/\operatorname{minFac}(n)+2$ 格 |

例如，$6$ 的最小素因子为 $2$，最大真因子为 $3$。读头在第 $6-3+2=5$ 格进入交接点。此前每次进入状态 2，读到的都是 0。这次它首次读到 1，证明停在执行下一条指令之前。这样，即使下一条指令尚未指定，结论也成立。

[一轮扫描](lean/Conjectures/Goldbach/TmShiftedTrialCore/Round.lean)把纸带布局和余数联系起来，[降序部分](lean/Conjectures/Goldbach/TmShiftedTrialCore/Descent.lean)确定第一次成功的试除，[纸带部分](lean/Conjectures/Goldbach/TmShiftedTrialCore/Tape.lean)把有限列表上的计算还原成双向无限纸带上的运行。设计思路参考了 [讨论 #9250](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/9250)。

## 2 · 直穿扫描时的纸带扩展

把第 $i$ 格替换成 $w(i)$ 个相同的格子，宽度至少为 1。起点和终点所在格保持原宽。若读头进入被拉宽的格子，它必须直穿该格，且这一步不能改变状态。

假设原运行依次读过的三个格子宽度为 1、4、2。扩展运行要花 $1+4+2=7$ 步。这时两台机器的状态相同，扩展纸带上每段的内容仍然与原纸带逐格对应。证明适用于每个运行前缀，也允许稍后从反方向重新访问同一段。[单段引理](lean/Conjectures/Goldbach/TmSweepExpansion/Block.lean)跟踪扫描时已写区域和未写区域的分界。

## 3 · 七种控制模板

参数 $a,b,c$ 表示三段长度，均至少为 2。按照题目的三类输入，把影响分类的长度截断后，可取的值如下。

| 输入类别 | 分类量 | 可能的值 |
|---|---|---|
| $k=0$ | $\min(b,4)$ | 2、3、4 |
| $k=1$ | $\min(b,3)$ | 2、3 |
| $k=2$ | $\min(c,3)$ | 2、3 |

正向证明给出插入额外格子的位置，保持读头位置的对应关系，以及初始纸带和目标纸带的颜色。反向证明在目标起点为 0 时，任何满足对应条件的扩展都保留表中的分类量。因此在这些条件下共有 $3+2+2=7$ 种代表。

## 4 · 五阶中心差分的双边界

这道题估计筛法中一个五因子项。对 $f(t)=\max(t,0)^2$，用 $D_x f(t)=f(t+x)-f(t-x)$ 表示一次中心差分。若 $0\le a\le b\le c\le d\le e$，设 $u=(a+b+c+d-e)/2$，$\delta=\max(u,0)$。五次差分取负得到 $K=-(D_aD_bD_cD_dD_e f)(0)$，满足

$$8\min(a,\delta)\min(b,\delta)\le K\le16\min(a,\delta)\min(b,\delta).$$

当 $\delta\le a$ 时，$K=8\delta^2$。当 $\delta\ge a+b$ 时，$K=16ab$。例如五个步长都取 1 时，$\delta=1.5$，$K=10$。

[展开引理](lean/Conjectures/Goldbach/RoughSharpFifthCenteredDifferenceBounds/Profile.lean)先用 $f(t)+f(-t)=t^2$ 配对，把 32 项化成 6 项。最难的情形是 $b\le u\le a+b$。写 $x=a+b-u$，$y=\max(u-c,0)$，$z=\max(u-d,0)$，则 $K/8=2ab-x^2-y^2-z^2$。由 $0\le z\le y\le x$ 和 $x+y\le a$，三个平方的和至多为 $(x+y)^2\le ab$，得到所需下界。

## 5 · 延迟返回时能认出多少个目标？

把读头从右侧返回第 0 格时的状态依次记下。若机器有 $k$ 个状态，返回至多 $r$ 次，把短记录补成长度 $r$ 后，可能的记录至多有 $k^r$ 种。

两个运行可能在不同时间结束，所以记录相同仍可能达到不同目标。证明让两次运行在左侧同步，越过右侧的整段往返。只要一方还没结束，两边当前可见的目标就相同。因此同一条补齐记录对应的目标集合按包含关系可比。取其中最大的集合，它包含这组每个输入自己的目标。若每次最多见到 $d$ 个目标，可区分的总数便满足 $n\le d k^r$。

## 6 · 在不同位置使用内存，能多区分多少个输入？

固定一条切口。每次运行只指定实际需要的初始辅助位，其他位置可以任意补全。如果两次运行的起始状态和位置相同，且部分赋值允许共同补全，两串返回状态就不可能一串是另一串的前缀。否则机器会在左侧同步重放，连终点的观测也相同。

在[计数引理](lean/Conjectures/Goldbach/TmAdaptiveMemoryReturnBudget/Pack.lean)中，令 $s_{ij}$ 是第 $i$ 个输入在切口 $j$ 的辅助位数，$r_{ij}$ 是返回次数。对补全的位串应用 Kraft 不等式，得到每列 $\sum_i 2^{-s_{ij}} k^{-r_{ij}}\le kh$，其中 $h$ 是可选起始位置的数量。对每一行应用算术平均与几何平均不等式，得到

$$n^m\le (kh)^m 2^B k^R.$$

这里 $m$ 是切口数，$B$ 和 $R$ 分别是单次运行的辅助位与返回次数总预算。证明允许同一次运行在各切口花费不同的预算。

这两题的返回模拟部分参考了 Goldbach Proofs 社区的 [TmReturnWordCapacity](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/TmReturnWordCapacity.lean)，沿用 Apache 2.0 许可证。

## 7 · 把固定乘积的 Jacobi 和化成一次求值

模素数 $p$ 工作，固定非零的 $N$。令 $J(\chi,\psi)$ 为 $\sum_x \chi(x)\psi(N-x)$ 的复共轭。只要两枚特征中有一枚非主，就有 $|J(\chi,\psi)|^2\le p$。[模平方上界的证明](lean/Conjectures/Goldbach/RoughJacobiSumContractionAtFixedProduct/Bound.lean)把变量换成 $x=Nt$，再区分一枚特征为主、两枚互逆和其余情况。这里参考了社区的 [SharpSingularSeriesRatios](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/SharpSingularSeriesRatios.lean)。

第二步固定 $\chi\psi=\eta$。给定非零的 $n,m$，把 $\psi$ 换成 $\eta\chi^{-1}$ 并对 $\chi$ 求和。特征正交性只留下满足 $xm=n(N-x)$ 的项。

- 如果 $n+m\ne 0$，唯一解是 $x=nN/(n+m)$，剩下的因子为 $(p-1)\eta((n+m)/N)$。
- 如果 $n+m=0$，方程无解。右侧也为零，因为每个特征在零点的值都为零。
- 如果 $n$ 或 $m$ 本来就是零，对应项直接消失。

因此可以对任意复权重 $F(n,m)$ 使用这个公式。权重本身不取共轭。

## 8 · 擦除右侧纸带至少要走多少步？

考虑 18 状态的机器。读头从右侧出发，最终停在左侧，沿途右侧纸带全被擦成同一个空白符。题目还有一项分离假设，即充分大的素数输入不能到达同一终态。

在每个切口记录左右两个方向越界后到达的控制状态。若两处记录相同，就能把它们之间的运行片段重复拼接，同时保留完整终态。两个切口的距离 $D$ 满足 $0<D<q$，其中 $q$ 是本次素数输入。由狄利克雷等差数列素数定理，$q+kD$ 中有任意大的素数，和分离假设矛盾。因此不同切口必须有不同记录。

如果向右跨过某条切口 $j$ 次，就必须向左跨过 $j+1$ 次。这样的记录至多有 $18^{2j+1}$ 种。[分层计数引理](lean/Conjectures/Goldbach/TmErasedCutCost/Count.lean)对每一层统计还需要更多往返的切口数，得到总步数的下界。拼接引理改编自社区的 [TmEraseControllerBlocks](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/main/lean/Conjectures/Goldbach/TmEraseControllerBlocks.lean)。

## 9 · 两条计算轨迹何时相遇？

机器按总和 $p+q$ 分行寻找素数对。当前行只搜索尚未检查的前缀，后续行每次将总和增加 2。如果一行找不到允许的素数对，就停在该行专属的终态。

两条轨迹相遇，当且仅当起始总和奇偶性相同，而且直到较大的起始总和为止，双方对哪些行会被阻断的判断完全一致。证明还给出所有相遇时间对。从第一次相遇的 $(u,v)$ 起，两边都再走 $d$ 步，只要运行仍有定义，就得到一次相遇。反过来，每次相遇都来自这样的同步推进。

[轨迹引理](lean/Conjectures/Goldbach/TmOrbitIntersection/Core.lean)没有预设偶数行一定能继续。若轨迹从不停机，它会经过无穷多个互异的行入口，因而不能重复状态。奇数行若能写成两个素数之和，必有一个素数是 2。选择足够大的奇合数再加 2，就能构造必定阻断的奇数行。

## 10 · 同一个素数倒数差能有多少种表示？

设 $P\le q<p<2P$，其中 $p,q$ 是素数，$1\le t<P^2$。三元组 $(p,q,t)$ 给出一个有理数

$$t\left(\frac1q-\frac1p\right)=\frac{t(p-q)}{pq}.$$

不同三元组可能给出相同的值。例如 $(11,7,7)$ 和 $(13,11,26)$ 都给出 $4/11$。固定其中一个三元组，记 $a=t(p-q)$。因为 $0<p-q<P$，差 $p-q$ 与 $pq$ 互素。又因为 $t<P^2\le pq$，约分后的分母至少保留一枚素数 $\ell$。

在同一个值的任意表示 $(p',q',t')$ 中，$\ell$ 必须是 $p'$ 或 $q'$。交叉相乘并用互素性可知 $p'-q'$ 整除 $a$。所以只要记下 $\ell$ 在哪边和这个正约数，就能还原两枚素数，再还原 $t'$。

若所有小于 $P^3$ 的正整数至多有 $D$ 个正约数，则每个值最多出现 $2D$ 次。对所有取值相同的有序对使用 $2xy\le x^2+y^2$，由对称性得到总权重上界 $2D\sum_x |w_x|^2$。这里允许任意有限三元组集合及复权重。

## 本地复核

安装 Lean 工具链管理器 elan 后，在仓库的 `verified/` 目录运行以下命令。Mathlib 的版本已锁定，首次运行需要联网获取依赖。

```sh
lake exe cache get
lake build
lake env lean Check.lean
```

[Check.lean](Check.lean) 导入 10 个成品定理并打印公理依赖。本次复核均只列出 `propext`、`Classical.choice`、`Quot.sound`。28 份证明源码与上游公开版本逐字节一致，见 [SHA-256 清单](SHA256SUMS)。源码沿用上游的 [Apache 2.0 许可证](LICENSE)。
