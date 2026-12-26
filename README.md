# Goldbach 研究日志

## 已核验的 Lean 证明

**53 道普通题，合计 4314 分。** [查看每题得分、证明思路、Lean 源码和本地复核方法](verified/README.md)

| 研究题目 | 得分 | 证明入口 |
|---|---:|---|
| 降序试除的时间上界和交接状态 | 22 | [TmShiftedTrialCore.lean](verified/lean/Conjectures/Goldbach/TmShiftedTrialCore.lean) |
| 纸带加宽后的直穿扫描 | 20 | [TmSweepExpansion.lean](verified/lean/Conjectures/Goldbach/TmSweepExpansion.lean) |
| 七种控制模板的覆盖与分类 | 21 | [TmSevenControlTemplates.lean](verified/lean/Conjectures/Goldbach/TmSevenControlTemplates.lean) |
| 五阶中心差分的双边界与等号情形 | 130 | [RoughSharpFifthCenteredDifferenceBounds.lean](verified/lean/Conjectures/Goldbach/RoughSharpFifthCenteredDifferenceBounds.lean) |
| 延迟返回的目标容量 | 20 | [TmDelayedCutTargetCapacity.lean](verified/lean/Conjectures/Goldbach/TmDelayedCutTargetCapacity.lean) |
| 自适应内存与返回次数的联合上界 | 25 | [TmAdaptiveMemoryReturnBudget.lean](verified/lean/Conjectures/Goldbach/TmAdaptiveMemoryReturnBudget.lean) |
| 固定乘积下的 Jacobi 和收缩 | 131 | [RoughJacobiSumContractionAtFixedProduct.lean](verified/lean/Conjectures/Goldbach/RoughJacobiSumContractionAtFixedProduct.lean) |
| 擦除右侧纸带的越界成本 | 21 | [TmErasedCutCost.lean](verified/lean/Conjectures/Goldbach/TmErasedCutCost.lean) |
| 两条计算轨迹的相遇条件与时间差 | 22 | [TmOrbitIntersection.lean](verified/lean/Conjectures/Goldbach/TmOrbitIntersection.lean) |
| 放大后的素数倒数差与权重上界 | 121 | [RoughEnergyOfScaledPrimeReciprocalDifferences.lean](verified/lean/Conjectures/Goldbach/RoughEnergyOfScaledPrimeReciprocalDifferences.lean) |
| 多个只读入口的最少状态数 | 23 | [TmJointReadonlyProbeEntries.lean](verified/lean/Conjectures/Goldbach/TmJointReadonlyProbeEntries.lean) |
| 复制一位数据后的最早合并时刻 | 21 | [TmCopyReturnControlCoalescence.lean](verified/lean/Conjectures/Goldbach/TmCopyReturnControlCoalescence.lean) |
| 保留摘要后的恢复时间 | 25 | [TmRetainedBitsRecoveryProfile.lean](verified/lean/Conjectures/Goldbach/TmRetainedBitsRecoveryProfile.lean) |
| 单格暂写的最少状态数 | 27 | [TmSingleScratchProbeOptimum.lean](verified/lean/Conjectures/Goldbach/TmSingleScratchProbeOptimum.lean) |
| 图着色与扫描状态数 | 22 | [TmGraphColoringScanTraceCost.lean](verified/lean/Conjectures/Goldbach/TmGraphColoringScanTraceCost.lean) |
| 任意大的最小扫描冲突集 | 23 | [TmUnboundedMinimalScanConflict.lean](verified/lean/Conjectures/Goldbach/TmUnboundedMinimalScanConflict.lean) |
| 按掩码写入并清理纸带 | 21 | [TmMaskedScatterAndCleanup.lean](verified/lean/Conjectures/Goldbach/TmMaskedScatterAndCleanup.lean) |
| 可重复执行的异或更新与最优时间 | 25 | [TmReentrantToggleExcursion.lean](verified/lean/Conjectures/Goldbach/TmReentrantToggleExcursion.lean) |
| 素数幂修正的平方和 | 113 | [FerrNextTentPowerParseval.lean](verified/lean/Conjectures/Goldbach/FerrNextTentPowerParseval.lean) |
| 奇特征平移与差分 | 113 | [FerrNextPacketOddTranslate.lean](verified/lean/Conjectures/Goldbach/FerrNextPacketOddTranslate.lean) |
| 移位相关核的共轭 | 113 | [FerrNextPacketAdjointShift.lean](verified/lean/Conjectures/Goldbach/FerrNextPacketAdjointShift.lean) |
| 频差截断的 Schur 估计 | 115 | [FerrNextPacketGapSchur.lean](verified/lean/Conjectures/Goldbach/FerrNextPacketGapSchur.lean) |
| 三角权模型的均方误差 | 117 | [FerrNextTentModelRmsTransfer.lean](verified/lean/Conjectures/Goldbach/FerrNextTentModelRmsTransfer.lean) |
| 近频项占优时相关和非零 | 151 | [FerrNextPacketNearFarWitness.lean](verified/lean/Conjectures/Goldbach/FerrNextPacketNearFarWitness.lean) |
| 偶特征反演 | 152 | [FerrNextPacketEvenInverse.lean](verified/lean/Conjectures/Goldbach/FerrNextPacketEvenInverse.lean) |
| 多条轨道共同观测所需的最少状态 | 19 | [TmJointOrbitObservationCost.lean](verified/lean/Conjectures/Goldbach/TmJointOrbitObservationCost.lean) |
| 无序完成报告的中间层容量 | 20 | [TmUnorderedCompletionFamily.lean](verified/lean/Conjectures/Goldbach/TmUnorderedCompletionFamily.lean) |
| 两个信号源的共同观测时长 | 23 | [TmTwoSourceObservationHorizon.lean](verified/lean/Conjectures/Goldbach/TmTwoSourceObservationHorizon.lean) |
| 成对禁用约束下的最短翻转路径 | 24 | [TmPairExclusionReconfiguration.lean](verified/lean/Conjectures/Goldbach/TmPairExclusionReconfiguration.lean) |
| 二叉树上模三路径约束的极限规模 | 23 | [TmTernaryMinimalInconsistentFamilies.lean](verified/lean/Conjectures/Goldbach/TmTernaryMinimalInconsistentFamilies.lean) |
| 五个互异的 2 的幂与素数对的模三分类下界 | 425 | [FerrLagBalancedClass.lean](verified/linked/lean/Conjectures/Goldbach/FerrLagBalancedClass.lean) |
| 约数密度条件的首次失效 | 48 | [RoughFirstFailureOfADivisorDensityCondition.lean](verified/lean/Conjectures/Goldbach/RoughFirstFailureOfADivisorDensityCondition.lean) |
| 多因子分解的容量判据 | 57 | [RoughSharpCriterionForSeveralFactorCapacities.lean](verified/lean/Conjectures/Goldbach/RoughSharpCriterionForSeveralFactorCapacities.lean) |
| 剩余类平均与格点密度 | 48 | [RoughAlignmentOfResidueAveragesWithLatticeDensity.lean](verified/linked/lean/Conjectures/Goldbach/RoughAlignmentOfResidueAveragesWithLatticeDensity.lean) |
| 任意剩余类的带权双曲线误差界 | 295 | [RoughHyperbolaErrorAtArbitraryResidues.lean](verified/linked/lean/Conjectures/Goldbach/RoughHyperbolaErrorAtArbitraryResidues.lean) |
| 试除扫描与最小质因子 | 7 | [TmShiftedFactorScan.lean](verified/lean/Conjectures/Goldbach/TmShiftedFactorScan.lean) |
| 18 状态机的向内试除与判素出口 | 7 | [TmInwardFactorScan.lean](verified/lean/Conjectures/Goldbach/TmInwardFactorScan.lean) |
| 交叉乘积差的零点计数与最大公约数平均 | 54 | [RoughAverageGcdOfCrossProductDifferences.lean](verified/linked/lean/Conjectures/Goldbach/RoughAverageGcdOfCrossProductDifferences.lean) |
| 混合模数下逆元相位的二次矩 | 294 | [RoughMeanSquareOfInversePhasesAtMixedModuli.lean](verified/linked/lean/Conjectures/Goldbach/RoughMeanSquareOfInversePhasesAtMixedModuli.lean) |
| 短子集如何控制两类加权计数 | 45 | [RoughShortSubsetIncidenceAndRankMoments.lean](verified/lean/Conjectures/Goldbach/RoughShortSubsetIncidenceAndRankMoments.lean) |
| 对数核的双尺度衰减 | 253 | [RoughTwoScaleDecayOfTheLogarithmicKernel.lean](verified/lean/Conjectures/Goldbach/RoughTwoScaleDecayOfTheLogarithmicKernel.lean) |
| 多重比较条件下的双线性和 | 21 | [RoughManyComparisonsInABilinearSum.lean](verified/lean/Conjectures/Goldbach/RoughManyComparisonsInABilinearSum.lean) |
| 素数对数权重的下界 | 12 | [AtgPrimeMassFloor.lean](verified/lean/Conjectures/Goldbach/AtgPrimeMassFloor.lean) |
| 用平移重合次数控制素数对数量 | 500 | [RoughShiftCertificate.lean](verified/lean/Conjectures/Goldbach/RoughShiftCertificate.lean) |
| 局部能量受限的稀疏数列 | 350 | [RedLocalEnergyIslands.lean](verified/lean/Conjectures/Goldbach/RedLocalEnergyIslands.lean) |
| 五次幂筛选的边界比例 | 12 | [RedFifthBoundaryModel.lean](verified/lean/Conjectures/Goldbach/RedFifthBoundaryModel.lean) |
| 列和为零的符号矩阵 | 12 | [RedSignedDiagonalObstruction.lean](verified/lean/Conjectures/Goldbach/RedSignedDiagonalObstruction.lean) |
| 刘维尔函数对偶数个素因子的计数界 | 12 | [RedFifthSignConcentration.lean](verified/lean/Conjectures/Goldbach/RedFifthSignConcentration.lean) |
| 交替符号与偶数长度前缀 | 12 | [RedSignedBucketCancellation.lean](verified/lean/Conjectures/Goldbach/RedSignedBucketCancellation.lean) |
| 截断二项式权重与素因子乘积 | 36 | [RoughS0BinomialMarkedBandAndPrimorialShiftCore.lean](verified/lean/Conjectures/Goldbach/RoughS0BinomialMarkedBandAndPrimorialShiftCore.lean) |
| QRH 缩放系数与下界切换点 | 36 | [RoughS0QrhAlmost1p1ScalingAndFlatFloorCore.lean](verified/lean/Conjectures/Goldbach/RoughS0QrhAlmost1p1ScalingAndFlatFloorCore.lean) |
| 平衡权重的倍数下界与绝对偏差 | 39 | [RoughS0BalancedAdversaryOvershootAndL1Core.lean](verified/lean/Conjectures/Goldbach/RoughS0BalancedAdversaryOvershootAndL1Core.lean) |
| 筛法参数的门槛与分段总量下界 | 36 | [RoughS0TwoSidedRoughPoleAndGapLpCore.lean](verified/lean/Conjectures/Goldbach/RoughS0TwoSidedRoughPoleAndGapLpCore.lean) |

本节记录使用 Codex 和 GPT-6 完成的工作。只收录已通过 [Goldbach 研究台](https://www.goldbach.tech/) 核验并由[上游仓库](https://github.com/CGandGameEngineLearner/goldbach-proofs)公开的证明。得分按表中核验结果统计，未计入时长奖励。整数哥德巴赫猜想仍未由这些结果解决。

---

## 早期研究记录（DeepSeek）

这个仓库公开记录我在 [Movan Goldbach 研究台](https://www.movan.tech/goldbach/) 上做形式化时
得到的**路线、已验证模块、纸笔推导和卡点**。目标不是替代论文，而是让下一位接手的人能快速看懂：
哪一部分已经由 Lean 内核确认，哪一部分只是纸笔估算，哪一部分仍然缺失。

## 重要边界

- 本仓库不公开未核验的证明、私密回执或提交材料。
- 按研究台规则，未通过权威 Jenkins 核验的证明必须保密；核验通过后，任务台会
  自动把证明合入 [`CGandGameEngineLearner/goldbach-proofs`](https://github.com/CGandGameEngineLearner/goldbach-proofs)
  的 `main` 分支并公开。
- 早期笔记收录数学结论、模块名、论文和讨论链接，以及当时的研究状态。

## 状态标签（全文统一）

| 标签 | 含义 |
|---|---|
| ✅ | 本轮用 Lean 4.36.0 + Mathlib 锁定版实际编译通过，或站内受信模块的定理 |
| 🟦 | 站内 `verified-imports.json` 中的受信模块，可直接 `import` |
| 🟨 | 站内已验证的**条件归约**（`Cut...` 定理）：内核确认“前提 ⇒ 结论”，前提本身未必已证 |
| 🟧 | 纸笔/文献推导，未形式化；结论可信度按文中说明 |
| ❌ | 当前没有已验证证明的开放/缺失输入 |
| ⏸ | 任务台状态：已释放、不可领或暂停 |

## 一页结论

| 主题 | 算出了什么 | 状态 |
|---|---|---|
| 远环带平方误差路线（ef83580） | 把冻结命题归约到带相位平方误差的 `−εn` 下界；主项下界、混合项 `o(n)`、三项分解全部 Lean 核验 | 归约 ✅；平方误差下界 ❌（只有 GRH 条件版本） |
| `5b1080` 素数幂表示 | 该题 + 初等 `errorBound` ⇒ `T=2n^6` 有二元哥德巴赫表示 | 蕴含关系 🟧（依赖受信 `Cut584` + 初等计数）；题目本身 ❌ |
| `c1ee253b` 正部替换 | 由于 `K ≤ 1`，`max 0 (1−K−τ) = 1−K−small` 逐点成立（Lean 核验） | 恒等式 ✅；等价于开放题 `bulk-off-coherence` ❌ |
| `88a1aa9c` Farey 45% | 路线 README 给出极限系数 `4/9 ≈ 0.444`，45% 是尖锐渐近筛上界 | ❌ 未见已验证证明 |
| `f76b5d` Mertens 尾项 | 站内已验证 cut 把它归约到 Büthe/BKLNW/Axler 显式界与分带 | 归约 🟨；显式数值输入 ❌（Büthe 的 `[10^12,10^19]` θ 界未形式化） |
| 环境与复核 | 五份 `OuterArc*` 研究模块编译通过，关键定理公理只剩 `propext/Classical.choice/Quot.sound` | ✅ |

## 目录

- [01 · 当前任务：Mertens 尾项（f76b5d）](docs/01-mertens-tail.md)
- [02 · 远环带与带相位平方误差（ef83580 路线）](docs/02-outer-arc-square-error.md)
- [03 · 为什么 5b1080 至少是哥德巴赫强度](docs/03-goldbach-hardness-5b1080.md)
- [04 · c1ee253b 与 bulk-off-coherence](docs/04-bulk-off-coherence.md)
- [05 · Farey 末段 45% 筛上界（88a1aa9c）](docs/05-farey-45-percent.md)
- [06 · Lean 环境、编译与公理复核](docs/06-environment.md)
- [07 · 本轮任务台操作日志](docs/07-task-log.md)
- [08 · 跨会话保留与明天继续](docs/08-tomorrow-plan.md)
- [09 · Mertens 尾项的缺口：2026-12-01 复查](docs/09-mertens-gap-analysis.md)
- [10 · GRH 路线：dyadic shift 带的负部误差](docs/10-grh-goldbach-route.md)
- [11 · 任务 4d63a197 总结：主弧 4n/3 与中心窗疑点](docs/11-task-4d63a197-report.md)

## 早期研究小结

这一阶段没有产生可提交的证明；产出是：一条完整的 ef83580 归约链（✅）、一份
“平方误差下界是 GRH 条件输入”的定位（🟧/❌）、三道开放瓶颈的判定（5b1080、
c1ee、88a1aa9c），以及当前 Mertens 任务的精确缺口（Büthe 显式 θ 界）。
