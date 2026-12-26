# Goldbach 研究台的 Lean 证明与积分记录

在 [Goldbach 研究台](https://www.goldbach.tech/) 完成了 53 道普通题，共获得 **4314 分**。表中只计这些题的核验得分，不含时长奖励。使用 Codex 和 GPT-6 编写，Lean 4.36.0 核验。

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
| 多个只读入口能共用多少控制状态？ | 23 | [TmJointReadonlyProbeEntries](lean/Conjectures/Goldbach/TmJointReadonlyProbeEntries.lean) | [0d906ba](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0d906ba73a65a36290bc5f5bf44f8f7f0922c1cb) |
| 把读到的位复制到途中，何时能合并控制态？ | 21 | [TmCopyReturnControlCoalescence](lean/Conjectures/Goldbach/TmCopyReturnControlCoalescence.lean) | [2730e1d](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2730e1dbe7e6bac5957bb3c944bd2f811cd434dd) |
| 保存了几位信息，能省多少恢复时间？ | 25 | [TmRetainedBitsRecoveryProfile](lean/Conjectures/Goldbach/TmRetainedBitsRecoveryProfile.lean) | [6281c6c](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6281c6c0e997fc3db40ab5c03055cef8257ec25e) |
| 只允许临时改写一格，最少需要多少个状态？ | 27 | [TmSingleScratchProbeOptimum](lean/Conjectures/Goldbach/TmSingleScratchProbeOptimum.lean) | [1aedbc1](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/1aedbc17b5c98b30fb9a9a6374831608369fdee0) |
| 图着色需要多少扫描状态？ | 22 | [TmGraphColoringScanTraceCost](lean/Conjectures/Goldbach/TmGraphColoringScanTraceCost.lean) | [fdb61d0](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fdb61d061ec45767a119f249f2e8f5027c8d3b09) |
| 能否构造任意大的最小冲突集？ | 23 | [TmUnboundedMinimalScanConflict](lean/Conjectures/Goldbach/TmUnboundedMinimalScanConflict.lean) | [f186e9e](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f186e9e9a968b706465fd21568891b620a17a522) |
| 怎样把远端一位写到指定位置，再清除临时标记？ | 21 | [TmMaskedScatterAndCleanup](lean/Conjectures/Goldbach/TmMaskedScatterAndCleanup.lean) | [f81e142](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f81e142fd8a822dd7d874af68054f173a0bf0ba4) |
| 一次异或更新后，机器能否直接再运行？ | 25 | [TmReentrantToggleExcursion](lean/Conjectures/Goldbach/TmReentrantToggleExcursion.lean) | [bf4ac6f](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bf4ac6f90664e1898a2a62759c8eb32884cd2a3a) |
| 把冯·曼戈尔特函数换成素数权，频谱改变了多少？ | 113 | [FerrNextTentPowerParseval](lean/Conjectures/Goldbach/FerrNextTentPowerParseval.lean) | [0772874](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0772874e5693df59003bd6001ef86417d4dbf32b) |
| 奇特征为什么能把相关和写成两组差分？ | 113 | [FerrNextPacketOddTranslate](lean/Conjectures/Goldbach/FerrNextPacketOddTranslate.lean) | [872d17f](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/872d17fe500601c50086943c1c361687cc4ca872) |
| 相关核取共轭后，移位怎样变化？ | 113 | [FerrNextPacketAdjointShift](lean/Conjectures/Goldbach/FerrNextPacketAdjointShift.lean) | [ab87677](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ab876776d2b9a08b577bc6a358d19d1967d4d6e4) |
| 怎样用行和与列和控制远频项？ | 115 | [FerrNextPacketGapSchur](lean/Conjectures/Goldbach/FerrNextPacketGapSchur.lean) | [8d534c8](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/8d534c881db65a9e632863296d249381a7f08a2f) |
| 均方误差能否控制所有移位的相关误差？ | 117 | [FerrNextTentModelRmsTransfer](lean/Conjectures/Goldbach/FerrNextTentModelRmsTransfer.lean) | [bcd2f60](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bcd2f605c85c668db3f1d10faf72f280701c3d1e) |
| 怎样判断远频项无法抵消近频项？ | 151 | [FerrNextPacketNearFarWitness](lean/Conjectures/Goldbach/FerrNextPacketNearFarWitness.lean) | [82e88d3](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/82e88d3dfc9e7f023732a58ef47cba0977016baa) |
| 只保留偶特征还能恢复什么？ | 152 | [FerrNextPacketEvenInverse](lean/Conjectures/Goldbach/FerrNextPacketEvenInverse.lean) | [6fa3b72](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6fa3b729ee37279034b039dc9556ef3cca4f9e4d) |
| 几条输出序列能否共用一个有限状态系统？ | 19 | [TmJointOrbitObservationCost](lean/Conjectures/Goldbach/TmJointOrbitObservationCost.lean) | [9679869](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/96798697f46c5a4781f068a6bc93895cc5664223) |
| 有 $2k$ 个开关，最多能准确识别多少种完成状态？ | 20 | [TmUnorderedCompletionFamily](lean/Conjectures/Goldbach/TmUnorderedCompletionFamily.lean) | [f31c46d](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f31c46d158c69cfc26b4bccf9d4cc2cbc0c7fd6a) |
| 两个有限信号源的输出连续相同多久，才能保证一直相同是可能的？ | 23 | [TmTwoSourceObservationHorizon](lean/Conjectures/Goldbach/TmTwoSourceObservationHorizon.lean) | [997a3fe](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/997a3fe2df29041269b226c75c64f8bc32948786) |
| 每步只改一位，怎样判断能否避开所有禁用组合？ | 24 | [TmPairExclusionReconfiguration](lean/Conjectures/Goldbach/TmPairExclusionReconfiguration.lean) | [a594645](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/a5946456381c5c10dc970dbfffbe76fe3328d9a6) |
| 一组约束整体无解，删去任意一条都有解，最多可以有几条？ | 23 | [TmTernaryMinimalInconsistentFamilies](lean/Conjectures/Goldbach/TmTernaryMinimalInconsistentFamilies.lean) | [1e2d12d](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/1e2d12d1c2e36050ffd5b2678b60582e7bd2eec6) |
| 固定移位除以 3 的余数后，剩下的素数对总权重仍有多大？ | 425 | [FerrLagBalancedClass](linked/lean/Conjectures/Goldbach/FerrLagBalancedClass.lean) | [fef6f40](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fef6f40e5535160eb3c26672c37ad94f4cdf44ce) |
| 乘积从哪一步开始不再满足约数密度条件？ | 48 | [RoughFirstFailureOfADivisorDensityCondition](lean/Conjectures/Goldbach/RoughFirstFailureOfADivisorDensityCondition.lean) | [34fb513](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/34fb513d01852875ac796d3bd4fd426b419af36c) |
| 给定各因子的大小上限，什么时候总能把整数拆开？ | 57 | [RoughSharpCriterionForSeveralFactorCapacities](lean/Conjectures/Goldbach/RoughSharpCriterionForSeveralFactorCapacities.lean) | [eb5ecff](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/eb5ecff50d2b8cae16155dbf72c441917f1ed144) |
| 按同余条件或最大公因数筛选格点，带权总和离预期有多远？ | 48 | [RoughAlignmentOfResidueAveragesWithLatticeDensity](linked/lean/Conjectures/Goldbach/RoughAlignmentOfResidueAveragesWithLatticeDensity.lean) | [a7459c2](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/a7459c203fa17762f630b3fdc897f2432832df86) |
| 乘积落入任意剩余类时，加权格点计数能偏离主项多远？ | 295 | [RoughHyperbolaErrorAtArbitraryResidues](linked/lean/Conjectures/Goldbach/RoughHyperbolaErrorAtArbitraryResidues.lean) | [3cbd43c](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/3cbd43c2e6ee01064d38fd1279739f31008cc378) |
| 怎样把每次试除的轨迹接成一次完整的最小质因子搜索？ | 7 | [TmShiftedFactorScan](lean/Conjectures/Goldbach/TmShiftedFactorScan.lean) | [a5c2fb1](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/a5c2fb1ad4a1d529dfcb9f9dd4974e1dde2a84fa) |
| 已知单轮商余扫描正确，整段程序会在哪一步找到最小因子或确认素数？ | 7 | [TmInwardFactorScan](lean/Conjectures/Goldbach/TmInwardFactorScan.lean) | [0d35d7b](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0d35d7beaa273ababe72b6c7b603c57c27733d02) |
| 两组三元组产生多少相同频率？频率不同的时候，模数与频率差的最大公约数平均有多大？ | 54 | [RoughAverageGcdOfCrossProductDifferences](linked/lean/Conjectures/Goldbach/RoughAverageGcdOfCrossProductDifferences.lean) | [c6293fb](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c6293fb9ee5b486f1e49774faf3f4d9177ab221b) |
| 不同模数的逆元指数和叠加时，怎样同时控制短区间波动和长区间的平均项？ | 294 | [RoughMeanSquareOfInversePhasesAtMixedModuli](linked/lean/Conjectures/Goldbach/RoughMeanSquareOfInversePhasesAtMixedModuli.lean) | [b04fe96](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/b04fe96c6c45c4ca86a57373a2a00e3c9085a6bb) |
| 只掌握短子集上的上界，怎样同时限制加权总量和固定大小的行数？ | 45 | [RoughShortSubsetIncidenceAndRankMoments](lean/Conjectures/Goldbach/RoughShortSubsetIncidenceAndRankMoments.lean) | [d25e26f](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/d25e26f76494a477b703b17c4bc141f775cc5ead) |
| 两个截断尺度相差任意大时，怎样证明同一个积分衰减界？ | 253 | [RoughTwoScaleDecayOfTheLogarithmicKernel](lean/Conjectures/Goldbach/RoughTwoScaleDecayOfTheLogarithmicKernel.lean) | [f3ef573](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f3ef573fd9b151f3c83961517471d11e01a2f6fe) |
| 给两组下标加上多条大小比较后，复数双线性和的上界会增加多少？ | 21 | [RoughManyComparisonsInABilinearSum](lean/Conjectures/Goldbach/RoughManyComparisonsInABilinearSum.lean) | [2c6cc27](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2c6cc271597279fd21f976efdaa525f8ec235d3b) |
| 去掉区间两端后，素数的对数权重之和还能达到区间长度的 99% 吗？ | 12 | [AtgPrimeMassFloor](lean/Conjectures/Goldbach/AtgPrimeMassFloor.lean) | [42f0f2d](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/42f0f2d511550a6d841560a75ef44fac75c76f61) |
| 平移重合次数的上界怎样推出素数对下界？ | 500 | [RoughShiftCertificate](lean/Conjectures/Goldbach/RoughShiftCertificate.lean) | [85646b7](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/85646b726756f31c415251b6e768c99ef0e52623) |
| 每个受限的等差数列上能量至多为 1，还能有无穷多个非零偶数项吗？ | 350 | [RedLocalEnergyIslands](lean/Conjectures/Goldbach/RedLocalEnergyIslands.lean) | [e77483a](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/e77483a113167a1255acbd4516655c3682078ed3) |
| 怎样构造任意大的整数，使五次幂筛选模型中的边界等式同时取等？ | 12 | [RedFifthBoundaryModel](lean/Conjectures/Goldbach/RedFifthBoundaryModel.lean) | [83f2ab1](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/83f2ab1fad92ab689e31b64b5ff9bf34c8100820) |
| 两个符号矩阵都满足每列和为零，行和的平方和还能相差多大？ | 12 | [RedSignedDiagonalObstruction](lean/Conjectures/Goldbach/RedSignedDiagonalObstruction.lean) | [727d8f8](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/727d8f8b90e17f12c92aefe52aca3d2e786453db) |
| 怎样从刘维尔函数之和的上界控制恰有两个或四个素因子的余项？ | 12 | [RedFifthSignConcentration](lean/Conjectures/Goldbach/RedFifthSignConcentration.lean) | [20052be](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/20052be7e17dda6f68f75ceb5391a85424669adf) |
| 所有偶数长度的前缀和都为零，两个符号序列的内积能否达到最小值？ | 12 | [RedSignedBucketCancellation](lean/Conjectures/Goldbach/RedSignedBucketCancellation.lean) | [d92dd29](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/d92dd2908c22fd7c2104d97c93535f82648bb955) |
| 怎样把标记权重写成二项分布，并估计截断后的质量？ | 36 | [RoughS0BinomialMarkedBandAndPrimorialShiftCore](lean/Conjectures/Goldbach/RoughS0BinomialMarkedBandAndPrimorialShiftCore.lean) | [6a65cbc](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6a65cbcc17df7981a693a10230fff9f7777b8900) |
| 缩放后哪一段仍能取固定下界 202.9？ | 36 | [RoughS0QrhAlmost1p1ScalingAndFlatFloorCore](lean/Conjectures/Goldbach/RoughS0QrhAlmost1p1ScalingAndFlatFloorCore.lean) | [2014720](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/20147208da30d66a7b9684e4b59143d66c667404) |
| 清空奇类后，偶类至少要放大多少倍？ | 39 | [RoughS0BalancedAdversaryOvershootAndL1Core](lean/Conjectures/Goldbach/RoughS0BalancedAdversaryOvershootAndL1Core.lean) | [9038b15](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/9038b15c5a4e4797e83cf6d4bb372363ef3c772d) |
| 参数接近临界值时门槛有多高？两段权重的比例约束能保证多大的总量？ | 36 | [RoughS0TwoSidedRoughPoleAndGapLpCore](lean/Conjectures/Goldbach/RoughS0TwoSidedRoughPoleAndGapLpCore.lean) | [9667061](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/9667061778da74a322e99b1b2c0033bb021cffd2) |

前三题研究怎样用有限状态的机器处理任意长度的输入。第一题给出判素子程序的交接条件。第二、三题说明在什么条件下可以把短纸带上的一次运行推广到长纸带，以及哪些短纸带值得检查。要得到完整的机器，还需构造并验证控制器。第四题研究筛法中出现的差分估计。第五、六题研究纸带上信息传递的上限。第七题把筛法里的一类特征求和化简。第八、九题分别研究擦除记录的代价与计算轨迹的相遇条件。第十题估计同一个有理数能由多少组素数倒数差表示。第十一到十四题给出读取、复制和恢复数据所需的时间或控制状态数。第十五、十六题把扫描状态数和着色、周期联系起来。第十七、十八题给出往返更新后可重新运行的机器。这些结果是研究台上的子问题，整数哥德巴赫猜想仍未解决。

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

## 11 · 多个只读入口能共用多少控制状态？

每个入口对应一个不同的正距离 $r_i$，最大距离是 $R$。探测点以外全为空白。机器要在恰好 $2r_i$ 步后停在原点，用两个固定的终态报告读到的位。多个入口共用一张只读转移表时，最少需要

$$\sum_i r_i + 2R + 1$$

个状态。全零输入上的去程状态决定了还要走多少步才停，也决定了还有多少步才转向。因此不同距离的去程无法合并。最远入口的回程则需要两条倒数链，探测点本身可以共用一个折返状态。

构造让较短的去程直接进入其中一条倒数链上的相应位置。这个位置在回程只会读到零，读一的指令可以用来切换到另一条链。这样一张表就能同时达到所有规定的时限。

## 12 · 把读到的位复制到途中，何时能合并控制态？

读头从原点走到第 $r$ 格，返回时把读到的位复制到第 $h$ 格，其中 $1\le h<r$。要求两条路径在第 $2r$ 步一起停机。如果希望从某时刻起，两种输入的控制态一直相同，最早只能从第 $2r-h+1$ 步开始。

两条路径在去程经过第 $h$ 格时还没看见数据，所以在该格留下的内容相同。回程最后一次读它是在第 $2r-h$ 步。如果此时状态已经相同，写下的位也就相同，无法完成复制。

构造使用 $r+4$ 个状态。去程给内部格做标记，单独跳过第 $h$ 格。回程沿途擦除标记，遇到缺口就写入数据，并立刻进入两路共用的清理状态。这个状态到原点读到零时直接停机。

## 13 · 保存了几位信息，能省多少恢复时间？

长度为 $m$ 的词前面有 $d$ 格空白，控制器在起步前最多保留 $h$ 位摘要。如果某组输入都能在 $2(d+t)$ 步内恢复整个词、还原纸带并返回原点，这组输入最多有 $2^{h+t}$ 种。

往返步数限制了读头能到达的最远位置。摘要相同、前 $t$ 位也相同的两个词，会在可及范围内同步运行。即使允许临时改写，先停机的一路也会迫使另一路给出相同的答案。

保留最后 $h$ 位，再去读前 $m-h$ 位，就能在 $2(d+m-h)$ 步内恢复每个词。若 $h=m$，摘要本身已包含整个词，可在零步时停机。代码也覆盖空词。

## 14 · 只允许临时改写一格，最少需要多少个状态？

回到单个距离 $r\ge5$ 的探测任务。每次运行最多允许一格偏离初始值，并且结束时必须复原。最少需要 $r+5$ 个状态。

去程已经需要 $r$ 个读零右行的状态。两个答案还需要两个读零停机的状态。余下的关键是证明至少需要三个读零左行的状态。因为最多一格被标记，回程必有相邻的两个空白格。若只剩两个读零左行的状态，这两格上的两条路径会迫使它们的读零后继仍属于这两个状态。

若第一格未被标记，机器就无法在原点停下。若第一格已标记，两条路径在第一格都必须擦除标记，其中一条指令又必须在探测点保留读到的一，产生矛盾。上界构造只标记第一格，另外使用一个折返状态、两个回扫状态和两个答案状态。

## 15 · 图着色需要多少扫描状态？

给定一张有 $m$ 条边的图，机器从每个顶点各自的入口开始，连续读零两轮。第一个输出标明新一轮的起点。读到编号为 $e$ 的边时，另一个输出必须把这条边的两个端点区分开。

不同相位的状态不能共用，因为接下来写出轮首标记的时刻不同。固定一个相位，相邻顶点也不能共用状态，否则沿相同的后续转移走到这条边的测试时刻，就会给出相同结果。因此用 $k$ 个状态恰好等价于能用 $\lfloor k/m\rfloor$ 种颜色着色。反过来，把颜色和相位配对即可构造机器。自环也包含在这个论证里。

## 16 · 能否构造任意大的最小冲突集？

对每个 $k\ge 2$，输入的第一个一位于 $k+i$，其中 $i=0$ 或 $k/2<i\le k$。机器直行，遇到一时停下，报告 $i$ 是否为零。完整输入集需要 $k+1$ 个状态，去掉任一输入后 $k$ 个就足够。

下界来自读零路径的周期性。若只有 $k$ 个状态，前 $k+1$ 个位置中必有重复。把这段周期反复向后推，取不超过 $k$ 的最远重复偏移，就会落入要求相反答案的区间。上界用模 $k+1$ 计数。删除正偏移 $j$ 后改用模 $j$ 计数，删除零偏移后则可统一报告否。

## 17 · 怎样把远端一位写到指定位置，再清除临时标记？

给定间距为 $r$ 的往返路线，在第 3 格到第 $r-1$ 格中选择目标。第 3 格必须选中，且不能连续漏选两格。用 $r+5$ 个状态和 $2r$ 步，就能把远端位复制到所有目标格，清空其他内部格，保留原点、远端和区间外的原始内容。

去程把目标格置零，把跳过的格子置一。第 1、2 格构成唯一一对连续的一。回程只需记住远端位和上一格的标记，就可以逐格写入结果，并在读到这一对标记后恰好回到起态。

## 18 · 一次异或更新后，机器能否直接再运行？

第 $h$ 格存有 $a$，第 $r$ 格存有 $b$，中间满足 $2\le h$ 且 $h+1<r$。机器把第 $h$ 格换成 $a\oplus b$，保留 $b$，恢复全部其他格和起态。构造用 $r+6$ 个状态，恰好走 $2r$ 步，中途不会返回起态。

去程在第 1 格和第 $h+1$ 格各留一个空位，保留第 $h$ 格的数据。回程见到第一个空位后，下一步专门处理数据位，避免把零数据当成标记。第二个空位通知机器回到起态。下界比较两条只在远端位不同的输入。若从未到达远端，它们就不可能在近端写下不同的结果。

## 19 · 把冯·曼戈尔特函数换成素数权，频谱改变了多少？

三角权记为 $W$。素数权 $P$ 只在素数上取 $\log p$，而 $\Lambda$ 还包括更高次素数幂。两种频谱相减，留下的正是 $W(\Lambda-P)$ 的特征和。在单位群上展开模方，用特征正交性消掉所有不同余项，得到精确等式
$$\sum_\chi |F_\Lambda(\chi)-F_P(\chi)|^2=\varphi(N)\sum_{a\in(\mathbb Z/N)^\times} W(a)^2(\Lambda(a)-P(a))^2.$$

## 20 · 奇特征为什么能把相关和写成两组差分？

用奇特征 $\omega$ 把求和变量从 $\chi$ 换成 $\chi\omega$。这是特征群上的双射，而且权 $\chi(-1)$ 变号。原和减去平移后的带权项给出原和的两倍。再对两个因子分别作差，就得到题中的差分公式。

## 21 · 相关核取共轭后，移位怎样变化？

先对每一项取共轭，再以 $\chi\eta$ 重新编号。这时两个指标交换，移位变成 $\eta^{-1}$，还剩一个来自负号处取值的因子。由 $\eta(-1)^2=1$ 可得
$$\overline{C_\eta(j,k)}=\eta(-1)C_{\eta^{-1}}(k,j).$$

## 22 · 怎样用行和与列和控制远频项？

只保留频差大于 $\delta$ 的项。指数因子模长为一，所以取绝对值后时间参数消失。再用 $2|a_j a_k|\le |a_j|^2+|a_k|^2$ 分开两个指标。若截断矩阵的绝对行和及列和都不超过 $B$，则远频项总量至多为 $B\sum_j |a_j|^2$。

## 23 · 均方误差能否控制所有移位的相关误差？

把真实谱记为 $F$，模型记为 $g$，误差为 $d=F-g$。展开相关和之差，得到两项交叉项及一项误差的自相关。特征群中的平移是双射，保留平方和。对三项分别使用柯西不等式，得到统一上界 $\varphi(N)(2AE+E^2)$。这里 $A$ 和 $E$ 分别控制真实谱和误差的均方根。

## 24 · 怎样判断远频项无法抵消近频项？

先把相关和展开为有序频率对之和，再按频差是否超过 $\delta$ 分成两部分。相位因子模长为一，所以所有远频项系数模长之和控制远频贡献。若近频和的模严格大于这个上界，两部分就无法相消。

## 25 · 只保留偶特征还能恢复什么？

先对全部移位做反演，得到 $\overline{H(-x)}H(x)$。把 $x$ 换成 $-x$ 会把这个乘积变成它的共轭。取两个表达式的平均，在特征一侧恰好消掉奇特征，在另一侧得到原乘积的实部。

## 26 · 几条输出序列能否共用一个有限状态系统？

每走到一个状态，随后全部输出就由这个状态确定。因此，两段不同的未来序列需要两个不同的状态。反过来，把所有序列中出现过的不同尾序列各自分配到一个状态。当前输出取首项，下一步删去首项。这样恰好用完所需的状态，多余状态可以原地不动。

## 27 · 有 $2k$ 个开关，最多能准确识别多少种完成状态？

把已经打开的开关记为一个集合。如果某个目标集合严格包含另一个目标，打开较大目标的一部分就会提前报告较小目标。所有目标因此构成反链，Sperner 定理给出上界 $\binom{2k}{k}$。从所有大小恰为 $k$ 的集合中选取目标，只有精确匹配时才报告，就能达到上界。

## 28 · 两个有限信号源的输出连续相同多久，才能保证一直相同是可能的？

若两张图分别有 $m$ 和 $n$ 个顶点，连续匹配 $mn$ 条边会经过 $mn+1$ 个顶点对。重复的一对之间形成可以无限重放的共同标记路径。这个界还不能再缩短。让第一张图每走 $m$ 步产生一次进位，让第二张图只接受至多 $n-1$ 次进位，就能匹配 $mn-1$ 步，却不可能一直走下去。

## 29 · 每步只改一位，怎样判断能否避开所有禁用组合？

如果第 $i$ 位的新值与第 $j$ 位的旧值冲突，第 $j$ 位就得先改。即使允许沿途重复修改，取各位第一次达到目标的时刻，也必须满足这些先后关系。反过来，按符合关系的次序逐位更新，两个旧值或两个新值的组合由端点的合法性保证，混合组合由次序保证。这样每个不同的位置只要改一次。

## 30 · 一组约束整体无解，删去任意一条都有解，最多可以有几条？

每个非空前缀取值为 0 或 1，每条路径要求沿途数值之和对 3 取余后等于指定颜色。若两棵首位不同的子树都出现了约束，可以分别借用删掉另一侧一条约束的解，再把它们合起来。因此所有路径首位相同，长度为 $h+1$ 时最多有 $2^h$ 条。取首位为 0 的所有路径，颜色定为尾部的 1 的个数加 2 再对 3 取余。沿每个前缀的赋值选择下一位，必然撞上一条不满足要求的路径。反过来，删掉一条路径后，沿它选择下一位，一旦分叉便按当前余数修正，就能同时满足所有剩余约束。

## 31 · 固定移位除以 3 的余数后，剩下的素数对总权重仍有多大？

取充分大的偶数 $n$，令 $L=\lfloor(\log_2 n)/20\rfloor$。从 $2^1,\dots,2^L$ 中选出五个不同的数，记它们的和为 $d$。对每个 $r\in\{0,1,2\}$ 且 $r\ne n\bmod 3$，把所有 $d\equiv r\pmod 3$ 对应的有序素数对 $p+q=n-d$ 的权重 $\log p\log q$ 相加。这个和至少是 $c\,nL^5$，两个允许的余类可以共用同一个正常数 $c$。

证明先允许指数重复，并保留顺序。因为 $2^j\equiv(-1)^j\pmod 3$，五个指数中有 $k$ 个偶数时，移位的余数由 $2k-5$ 决定。我把模 3 条件与其他小素数条件分开，分别估计奇、偶指数产生的分布，借助社区已核验的素数相关和与矩估计，为每个允许的余类选出贡献足够大的部分。最后扣除含重复指数的五元组，再用二进制展开的唯一性消去排列造成的重复计数。

结果允许在两个素数之外再加五个 2 的幂。它没有给出任意充分大偶数只用两个素数的表示。

## 32 · 乘积从哪一步开始不再满足约数密度条件？

对每个正整数，取满足密度条件的最大约数，再用余因子的最小质因子定位第一次失效。证明这种拆分唯一后，就能给不满足条件的无平方因子整数重新分组，得到适用于任意实权重的求和恒等式。

## 33 · 给定各因子的大小上限，什么时候总能把整数拆开？

把所有可能的容量分配归结为一组约数不等式。充分性从最大的质因子开始，把它放入剩余容量最大的位置。必要性让其余位置的容量略低于指定约数的最小质因子，迫使这个约数落在同一位置。最后证明判据在两个整数相乘时如何传递。

## 34 · 按同余条件或最大公因数筛选格点，带权总和离预期有多远？

先计算两种筛法共有的密度主项，分别控制每段前缀上的计数误差。对最大公因数条件用有限容斥去掉非互素的项，再用分部求和把误差转化为权重的端点值与总变差。

## 35 · 乘积落入任意剩余类时，加权格点计数能偏离主项多远？

把目标剩余类和模数的最大公因数记作 g。先用社区已核验的 FareyHyperbolaRectangles 处理互素目标，再用整周期相消处理任意长度的区间。用莫比乌斯反演按约数拆分一般的 g，最后分别对横、纵两个方向分部求和，得到含约数个数平方和两项权重总变差的误差界。

## 36 · 怎样把每次试除的轨迹接成一次完整的最小质因子搜索？

把单次试除当作题目给定的前提。在余数非零时，证明向左和向右的两段扫描会补齐原来的空位，并在下一个试除位置留下标记。两段扫描连同转向和交接恰好多用两倍余数加两步。沿最小质因子之前的试除位置归纳，分别核对质数和合数的停点、时间及读头边界。

## 37 · 已知单轮商余扫描正确，整段程序会在哪一步找到最小因子或确认素数？

从初始磁带开始，证明每一轮的商、正余数和回写位置都与下一轮对齐。用最小停止下标同时处理合数和素数，覆盖完全平方数和 n=4、5 的边界，并核对每个检查点的时刻。

## 38 · 两组三元组产生多少相同频率？频率不同的时候，模数与频率差的最大公约数平均有多大？

交换两组三元组的坐标，把频率相等改写成三因子乘积相等，用 Piltz 约数函数的二次矩处理。非零差按公因数分组，每个固定距离至多对应左右两个值，再用平方和控制重数。

## 39 · 不同模数的逆元指数和叠加时，怎样同时控制短区间波动和长区间的平均项？

展开平方后，把两个相位放到公共模数 q·u₁·v₁ 上。用模逆元恒等式和互素消去，把新系数的公因数控制在交叉差允许的范围内。再用不完全 Kloosterman 和估计、分部求和与约数界，对所有长度统一估计。

## 40 · 只掌握短子集上的上界，怎样同时限制加权总量和固定大小的行数？

把每行的元素集合拆成子集，给每个子集乘上阈值减去总代价。超过阈值的项都非正，删掉它们得到上界。按子集大小取指数权时，把所有元素的贡献相乘就能得到完整的权和。固定子集大小时，标出一个元素再删除它，便能算出每个元素被计入了多少次。最后，把互不重复的有序选法放宽到所有有序选法，得到阶乘形式的上界。

## 41 · 两个截断尺度相差任意大时，怎样证明同一个积分衰减界？

把幂函数的增量分成小于和大于一的两段，用指数 z 与 min(1, z) 的两个幂控制。对每一段，把两个截断因子分别缩放到同一条曲线，再用平方和控制乘积。沿对角线方向作保测度的变量替换后，二重积分分成两个一维积分。条件 1/2 < z < 3/2 保证它们在零点与无穷远都收敛，剩余的尺度因子给出 (hk)^(3/2−z)。

## 42 · 给两组下标加上多条大小比较后，复数双线性和的上界会增加多少？

把每条比较按最高位拆开。最高位相同的部分取两组符号权重的平均，就能同时保留两块对角项。最高位不同且满足条件的部分只需一次原始估计。先对位数归纳，再对比较条数归纳。

## 43 · 去掉区间两端后，素数的对数权重之和还能达到区间长度的 99% 吗？

对充分大的偶数 n，可以。用切比雪夫函数 θ 表示不超过 n − 3 的所有素数的对数之和，再减去 log 2。由素数定理，θ(n − 3) 最终超过 0.995(n − 3)。多出的 0.005n 足以补上区间端点和 log 2 的损失，从而得到题目要求的 0.99n 下界。

## 44 · 平移重合次数的上界怎样推出素数对下界？

题目给定一个筛法下界和一组平移量。记预期规模为 Y，实际有序素数对数为 G。若 G ≤ Y/50，筛法下界迫使至少有 3.24Y 个候选合数。把这些合数按给定的平移量逐一平移，所有落点占据的区间长度至多为 1.01N。按落点计数后，用柯西不等式给出重合次数的下界。扣除相同平移量对应的对角项，剩下的次数仍超过题设上界。因此 G > Y/50。证明使用了题设的两个估计，这些估计本身仍需独立证明。

## 45 · 每个受限的等差数列上能量至多为 1，还能有无穷多个非零偶数项吗？

取 4 的非负整数次幂的示性函数。题设中的等差数列都落在 $[n,3n]$ 中，而两个不同的 4 的幂至少相差 4 倍。公差为正，所以只有至多一个位置能取值 1，平方和自然不超过 1。与此同时，$4^{b+1}$ 比任意给定界限 $b$ 大，且是偶数。这个例子说明，仅靠这样的局部能量界，无法排除无穷多个例外。

## 46 · 怎样构造任意大的整数，使五次幂筛选模型中的边界等式同时取等？

给定下界 $b$，取 $m=10(b+1)$，将它按 $3:5:2$ 分成 $t,u,v$。三部分都是正整数。代入后 $10t=3m$、$5v=m$ 和 $5(u+v)=2m+5t$ 同时成立。这里构造的是满足这些等式的整数模型，没有把这一比例假设成实际素数的分布。

## 47 · 两个符号矩阵都满足每列和为零，行和的平方和还能相差多大？

给长度 $2k$ 的向量 $s$ 的前 $k$ 项赋值 $1$，后 $k$ 项赋值 $-1$。令 $A_{ij}=s_i$、$B_{ij}=s_i s_j$。两者每列的和都是零，$B$ 每行的和也为零。$A$ 每行都是常量，行和的绝对值为 $2k$，所以行和的平方和为 $(2k)^3$。

## 48 · 怎样从刘维尔函数之和的上界控制恰有两个或四个素因子的余项？

按重数计算素因子的个数。对每个余项 $m$，个数为 2 或 4 时 $1+\lambda(m)=2$，其他情形下 $1+\lambda(m)\geq 0$。逐项求和得 $2(T_2+T_4)\leq M+L$，代入题设给出的 $L$ 的上界即可。这个证明还保留了更强的一点，即不需要先假设素数对集合为空。

## 49 · 所有偶数长度的前缀和都为零，两个符号序列的内积能否达到最小值？

令第一个序列按 $1,-1$ 交替，第二个序列逐项取反。每相邻两项组成的一对之和为零，用归纳法就能得到所有偶数长度前缀和为零。两个序列在每个位置上的乘积都是 $-1$，相加恰得 $-2k$。

## 50 · 怎样把标记权重写成二项分布，并估计截断后的质量？

将两种权重的和记为 $Y$，把标记项在其中的占比记为 $\gamma$。按阶乘公式逐项提出 $Y^k/k!$，余下的和就是二项分布的低阶部分。若截断没有删项，直接用二项式定理得到 1。若只留前 $K$ 项，对 $0<t\le 1$ 和 $r<K$ 用 $t^{K-1}\le t^r$，就可以把上界延长到整个二项展开。最后分别用 $1+x\le e^x$ 和欧拉函数的乘积公式处理另外两项。

## 51 · 缩放后哪一段仍能取固定下界 202.9？

先写出 $(1-\theta-\varepsilon)/(1-\theta)=1-\varepsilon/(1-\theta)$，并用 $0<\varepsilon<1-\theta$ 确认比例落在 $(0,1)$。将题设七项几何和保留成分数，可以直接算出 $C^\sharp(1/2)<3300$，再由倒数的单调性证明 $C^\sharp$ 严格递增。把 $60/(1-\theta)+1\le202.9$ 两侧乘以正数 $1-\theta$，得到切换点 $\theta=473/673$。最后利用 $\varepsilon L>1$ 得到缩放量严格小于 $\sqrt q$。

## 52 · 清空奇类后，偶类至少要放大多少倍？

把粗数上的原总量拆成偶类 $S_e$ 与奇类 $S_o$。粗数集合外的权重没有变化，奇类被清空，因此偶类必须承接 $S_e+S_o$。逐点放大上限 $M$ 至少为 $(S_e+S_o)/S_e$。当 $S_o>S_e$ 时这个值严格大于 2。若在偶类上统一按最低倍数放大，增加量和奇类的减少量各为 $S_o$，总绝对偏差恰为 $2S_o$。最后用对数的有理上界证明 $(1+\log 2)/\log 2>2.44$。

## 53 · 参数接近临界值时门槛有多高？两段权重的比例约束能保证多大的总量？

由 $\gamma<1/2$ 可知 $1-2\gamma>0$。把原不等式分别解出 $K_0$ 与 $K_0-k_0$ 的门槛，再取 $\gamma=1/2-1/(M+4)$，证明门槛可以超过任意正数 $M$。对后一问，从首项至少为 1 和逐项增长率至少为 $c>1$ 推出前 $g$ 项之和至少为 $(c^g-1)/(c-1)$。题设要求后段之和至少为前段的 $2c/\eta$ 倍，合并便得到总量下界。

## 本地复核

下面的命令复核只依赖 Mathlib 的题目。引用社区模块的题目请看[社区依赖复核](#社区依赖复核)。安装 Lean 工具链管理器 elan 后，在仓库的 `verified/` 目录运行以下命令。Mathlib 的版本已锁定，首次运行需要联网获取依赖。

```sh
lake exe cache get
lake build
lake env lean Check.lean
lake env lean CheckToggle.lean
lake env lean CheckFerrNextTentPowerParseval.lean
lake env lean CheckFerrNextPacketOddTranslate.lean
lake env lean CheckFerrNextPacketAdjointShift.lean
lake env lean CheckFerrNextPacketGapSchur.lean
lake env lean CheckFerrNextTentModelRmsTransfer.lean
lake env lean CheckFerrNextPacketNearFarWitness.lean
lake env lean CheckFerrNextPacketEvenInverse.lean
lake env lean CheckTmJointOrbitObservationCost.lean
lake env lean CheckTmUnorderedCompletionFamily.lean
lake env lean CheckTmTwoSourceObservationHorizon.lean
lake env lean CheckTmPairExclusionReconfiguration.lean
lake env lean CheckTmTernaryMinimalInconsistentFamilies.lean
lake env lean CheckRoughFirstFailureOfADivisorDensityCondition.lean
lake env lean CheckRoughSharpCriterionForSeveralFactorCapacities.lean
lake env lean CheckTmShiftedFactorScan.lean
lake env lean CheckTmInwardFactorScan.lean
lake env lean CheckRoughShortSubsetIncidenceAndRankMoments.lean
lake env lean CheckRoughTwoScaleDecayOfTheLogarithmicKernel.lean
lake env lean CheckRoughManyComparisonsInABilinearSum.lean
lake env lean CheckAtgPrimeMassFloor.lean
lake env lean CheckRoughShiftCertificate.lean
lake env lean CheckRedLocalEnergyIslands.lean
lake env lean CheckRedFifthBoundaryModel.lean
lake env lean CheckRedSignedDiagonalObstruction.lean
lake env lean CheckRedFifthSignConcentration.lean
lake env lean CheckRedSignedBucketCancellation.lean
lake env lean CheckRoughS0BinomialMarkedBandAndPrimorialShiftCore.lean
lake env lean CheckRoughS0QrhAlmost1p1ScalingAndFlatFloorCore.lean
lake env lean CheckRoughS0BalancedAdversaryOvershootAndL1Core.lean
lake env lean CheckRoughS0TwoSidedRoughPoleAndGapLpCore.lean
```

第 17、18 题各自定义了同名的 `SweepTape` 引理。为保留官方源码，两道题分开导入。两种复核方式合计导入 53 个成品定理并打印公理依赖。本次复核均只列出 `propext`、`Classical.choice`、`Quot.sound`。174 份证明源码与上游公开版本逐字节一致，见 [SHA-256 清单](SHA256SUMS)。源码沿用上游的 [Apache 2.0 许可证](LICENSE)。

## 社区依赖复核

### FerrLagBalancedClass

主文件和 41 个辅助文件与[上游公开提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/fef6f40e5535160eb3c26672c37ad94f4cdf44ce)一致，另用到社区的 239 个已核验模块。社区模块由各自作者完成，未算入我的源码或积分。清单分别记录[本题文件](linked/FerrLagBalancedClass/Source-SHA256SUMS)和[社区依赖](linked/FerrLagBalancedClass/Import-SHA256SUMS)的 SHA-256。

从本仓库的 `verified/` 目录出发，在独立的临时目录里取出上游工程。以下命令会对照清单校验两组文件，再用上游锁定的依赖编译定理。首次构建可能需要较长时间。

```sh
(
  set -e
  workdir=$(mktemp -d)
  checks="$PWD/linked/FerrLagBalancedClass"
  git init -q "$workdir"
  git -C "$workdir" fetch --depth=1 https://github.com/CGandGameEngineLearner/goldbach-proofs.git fef6f40e5535160eb3c26672c37ad94f4cdf44ce
  git -C "$workdir" checkout --detach FETCH_HEAD
  cd "$workdir"
  shasum -a 256 -c "$checks/Source-SHA256SUMS"
  shasum -a 256 -c "$checks/Import-SHA256SUMS"
  cd lean
  lake exe cache get
  lake build Conjectures.Goldbach.FerrLagBalancedClass
  lake env lean "$checks/CheckFerrLagBalancedClass.lean"
)
```

### RoughAlignmentOfResidueAveragesWithLatticeDensity

主文件和 4 个辅助文件与[上游公开提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/a7459c203fa17762f630b3fdc897f2432832df86)一致，另用到社区的 1 个已核验模块。社区模块由各自作者完成，未算入我的源码或积分。清单分别记录[本题文件](linked/RoughAlignmentOfResidueAveragesWithLatticeDensity/Source-SHA256SUMS)和[社区依赖](linked/RoughAlignmentOfResidueAveragesWithLatticeDensity/Import-SHA256SUMS)的 SHA-256。

从本仓库的 `verified/` 目录出发，在独立的临时目录里取出上游工程。以下命令会对照清单校验两组文件，再用上游锁定的依赖编译定理。首次构建可能需要较长时间。

```sh
(
  set -e
  workdir=$(mktemp -d)
  checks="$PWD/linked/RoughAlignmentOfResidueAveragesWithLatticeDensity"
  git init -q "$workdir"
  git -C "$workdir" fetch --depth=1 https://github.com/CGandGameEngineLearner/goldbach-proofs.git a7459c203fa17762f630b3fdc897f2432832df86
  git -C "$workdir" checkout --detach FETCH_HEAD
  cd "$workdir"
  shasum -a 256 -c "$checks/Source-SHA256SUMS"
  shasum -a 256 -c "$checks/Import-SHA256SUMS"
  cd lean
  lake exe cache get
  lake build Conjectures.Goldbach.RoughAlignmentOfResidueAveragesWithLatticeDensity
  lake env lean "$checks/CheckRoughAlignmentOfResidueAveragesWithLatticeDensity.lean"
)
```

### RoughHyperbolaErrorAtArbitraryResidues

主文件和 9 个辅助文件与[上游公开提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/3cbd43c2e6ee01064d38fd1279739f31008cc378)一致，另用到社区的 1 个已核验模块。社区模块由各自作者完成，未算入我的源码或积分。清单分别记录[本题文件](linked/RoughHyperbolaErrorAtArbitraryResidues/Source-SHA256SUMS)和[社区依赖](linked/RoughHyperbolaErrorAtArbitraryResidues/Import-SHA256SUMS)的 SHA-256。

从本仓库的 `verified/` 目录出发，在独立的临时目录里取出上游工程。以下命令会对照清单校验两组文件，再用上游锁定的依赖编译定理。首次构建可能需要较长时间。

```sh
(
  set -e
  workdir=$(mktemp -d)
  checks="$PWD/linked/RoughHyperbolaErrorAtArbitraryResidues"
  git init -q "$workdir"
  git -C "$workdir" fetch --depth=1 https://github.com/CGandGameEngineLearner/goldbach-proofs.git 3cbd43c2e6ee01064d38fd1279739f31008cc378
  git -C "$workdir" checkout --detach FETCH_HEAD
  cd "$workdir"
  shasum -a 256 -c "$checks/Source-SHA256SUMS"
  shasum -a 256 -c "$checks/Import-SHA256SUMS"
  cd lean
  lake exe cache get
  lake build Conjectures.Goldbach.RoughHyperbolaErrorAtArbitraryResidues
  lake env lean "$checks/CheckRoughHyperbolaErrorAtArbitraryResidues.lean"
)
```

### RoughAverageGcdOfCrossProductDifferences

主文件和 4 个辅助文件与[上游公开提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c6293fb9ee5b486f1e49774faf3f4d9177ab221b)一致，另用到社区的 1 个已核验模块。社区模块由各自作者完成，未算入我的源码或积分。清单分别记录[本题文件](linked/RoughAverageGcdOfCrossProductDifferences/Source-SHA256SUMS)和[社区依赖](linked/RoughAverageGcdOfCrossProductDifferences/Import-SHA256SUMS)的 SHA-256。

从本仓库的 `verified/` 目录出发，在独立的临时目录里取出上游工程。以下命令会对照清单校验两组文件，再用上游锁定的依赖编译定理。首次构建可能需要较长时间。

```sh
(
  set -e
  workdir=$(mktemp -d)
  checks="$PWD/linked/RoughAverageGcdOfCrossProductDifferences"
  git init -q "$workdir"
  git -C "$workdir" fetch --depth=1 https://github.com/CGandGameEngineLearner/goldbach-proofs.git c6293fb9ee5b486f1e49774faf3f4d9177ab221b
  git -C "$workdir" checkout --detach FETCH_HEAD
  cd "$workdir"
  shasum -a 256 -c "$checks/Source-SHA256SUMS"
  shasum -a 256 -c "$checks/Import-SHA256SUMS"
  cd lean
  lake exe cache get
  lake build Conjectures.Goldbach.RoughAverageGcdOfCrossProductDifferences
  lake env lean "$checks/CheckRoughAverageGcdOfCrossProductDifferences.lean"
)
```

### RoughMeanSquareOfInversePhasesAtMixedModuli

主文件和 6 个辅助文件与[上游公开提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/b04fe96c6c45c4ca86a57373a2a00e3c9085a6bb)一致，另用到社区的 3 个已核验模块。社区模块由各自作者完成，未算入我的源码或积分。清单分别记录[本题文件](linked/RoughMeanSquareOfInversePhasesAtMixedModuli/Source-SHA256SUMS)和[社区依赖](linked/RoughMeanSquareOfInversePhasesAtMixedModuli/Import-SHA256SUMS)的 SHA-256。

从本仓库的 `verified/` 目录出发，在独立的临时目录里取出上游工程。以下命令会对照清单校验两组文件，再用上游锁定的依赖编译定理。首次构建可能需要较长时间。

```sh
(
  set -e
  workdir=$(mktemp -d)
  checks="$PWD/linked/RoughMeanSquareOfInversePhasesAtMixedModuli"
  git init -q "$workdir"
  git -C "$workdir" fetch --depth=1 https://github.com/CGandGameEngineLearner/goldbach-proofs.git b04fe96c6c45c4ca86a57373a2a00e3c9085a6bb
  git -C "$workdir" checkout --detach FETCH_HEAD
  cd "$workdir"
  shasum -a 256 -c "$checks/Source-SHA256SUMS"
  shasum -a 256 -c "$checks/Import-SHA256SUMS"
  cd lean
  lake exe cache get
  lake build Conjectures.Goldbach.RoughMeanSquareOfInversePhasesAtMixedModuli
  lake env lean "$checks/CheckRoughMeanSquareOfInversePhasesAtMixedModuli.lean"
)
```
