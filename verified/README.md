# Goldbach 研究台的 Lean 证明与积分记录

在 [Goldbach 研究台](https://www.goldbach.tech/) 完成了 4 道普通题，共获得 **193 分**。表中只计这四题的核验得分，不含时长奖励。使用 Codex 和 GPT-6 编写，Lean 4.36.0 核验。

| 问题 | 核验得分 | 本仓库源码 | 上游公开记录 |
|---|---:|---|---|
| 怎样在纸带上做降序试除？ | 22 | [TmShiftedTrialCore](lean/Conjectures/Goldbach/TmShiftedTrialCore.lean) | [c60b179](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c60b17955e68965e08df3a65595a3aac71e3591b) |
| 把一个格子拉宽，机器还能按原路线走吗？ | 20 | [TmSweepExpansion](lean/Conjectures/Goldbach/TmSweepExpansion.lean) | [6913a00](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6913a00edd2a11e5f95e27b768232bf7dfe5e819) |
| 为什么只需检查七种控制模板？ | 21 | [TmSevenControlTemplates](lean/Conjectures/Goldbach/TmSevenControlTemplates.lean) | [dbac167](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/dbac1675f53e3487395e926665224c71d38fe156) |
| 五次中心差分的大小由哪些步长控制？ | 130 | [RoughSharpFifthCenteredDifferenceBounds](lean/Conjectures/Goldbach/RoughSharpFifthCenteredDifferenceBounds.lean) | [496b8ef](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/496b8efa2174133f985422c97e48e5496731d122) |

前三题研究怎样用有限状态的机器处理任意长度的输入。第一题给出判素子程序的交接条件。第二、三题说明在什么条件下可以把短纸带上的一次运行推广到长纸带，以及哪些短纸带值得检查。要得到完整的机器，还需构造并验证控制器。第四题研究筛法中出现的差分估计。四项结果都没有证明整数哥德巴赫猜想。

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

## 本地复核

安装 Lean 工具链管理器 elan 后，在仓库的 `verified/` 目录运行以下命令。Mathlib 的版本已锁定，首次运行需要联网获取依赖。

```sh
lake exe cache get
lake build
lake env lean Check.lean
```

[Check.lean](Check.lean) 导入四个成品定理并打印公理依赖。本次复核四者都只列出 `propext`、`Classical.choice`、`Quot.sound`。14 份证明源码与上游公开版本逐字节一致，见 [SHA-256 清单](SHA256SUMS)。源码沿用上游的 [Apache 2.0 许可证](LICENSE)。
