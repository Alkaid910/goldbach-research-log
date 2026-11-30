# 06 · Lean 环境、编译与公理复核

## 工具链

- Lean：`4.36.0`
  - commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`
  - 平台：`arm64-apple-darwin24.6.0`
- Mathlib：锁定 commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- 未运行 `lake update`；工具链与依赖按仓库 `lean-toolchain` / `lake-manifest.json` 固定。

## 五份研究模块

本轮实际编译的模块（源文件不放进本公开仓库，避免混入任务提交材料）：

| 模块 | 行数 | 内容 |
|---|---|---|
| `OuterArcFourier` | 203 | 冻结命题、傅里叶展开、非对角归约 |
| `OuterArcShell` | 383 | 外壳几何、Ramanujan–sinc 核 |
| `OuterArcPrincipal` | 165 | 主项模型单侧下界 |
| `OuterArcError` | 106 | 三项分解 |
| `OuterArcMixed` | 104 | 混合项 `o(n)`、最终接回 |

编译方式（在独立工作目录，`LEAN_PATH` 指向已编译的 Mathlib 与社区模块）：

```sh
LEAN_PATH="$PWD/build:$DEPS/build:$(cat /tmp/leanpath.txt)" \
  lean -o build/OuterArcShell.olean src/OuterArcShell.lean
# 然后依次 Principal、Error、Mixed、Frequency
```

结果：

```text
OuterArcShell      58s   exit 0
OuterArcPrincipal  39s   exit 0
OuterArcError      46s   exit 0
OuterArcMixed      50s   exit 0
OuterArcFrequency  44s   exit 0
```

## 公理复核

对六条关键定理执行 `#print axioms`，输出均为：

```text
[propext, Classical.choice, Quot.sound]
```

涉及的定理：

- `OuterArcFourier.principalShell_floor`
- `OuterArcFourier.eventually_mixed_bound`
- `OuterArcFourier.eventual_square_decomposition`
- `OuterArcFourier.frozen_of_square_error_floor`
- `OuterArcFourier.frozen_iff_even_far_floor`
- `OuterArcFourier.frozenStatement_iff`

没有 `sorryAx`、`native_decide` 或额外公理。

## 任务台受信模块

本轮引用的受信模块（`verified-imports.json` 中可查）包括：

- `Conjectures.Cuts.Cut584ede169c1cf43f6e5d85b1`
- `Conjectures.Goldbach.MertensAbelBridge`
- `Conjectures.Goldbach.MertensSmallRangeCert`
- `Conjectures.Goldbach.ExplicitPsiSubTheta`
- `Conjectures.Cuts.Cutcbd995ca271d2968fc53f02f`
- `Conjectures.Cuts.Cute683ce7a59f46c2965a96e8d`
- `Conjectures.Cuts.Taskec12cb4558cf34f866ffdd89`
- `Conjectures.Goldbach.BulkClippedDefectCap`
- `Conjectures.Goldbach.BulkOffCoherenceTransfer`
- `Conjectures.Goldbach.FrontierGrhMediumZones`

注意：受信索引里没有 `SevenEighths` / `ZeroFree` / `QuasiRH` / `LFunction`
这类无条件零自由模块；也没有 Büthe 2018 的显式 θ 界。
