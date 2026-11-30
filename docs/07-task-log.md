# 07 · 本轮任务台操作日志

时间均为 2026-11-30（Asia/Shanghai）。所有 `claim` / `release` 都走官方
`tools/goldbach.py`；未推送任务分支、未创建 PR。

## 1. 交接任务 ef83580：已不可领

交接 checkout `goldbach-work4` 的状态：

```text
Task:  L-goldbach-cut-ef83580acdbf0d5466265099 (prove)
State: released
```

在新 checkout `goldbach-work5` 按 ID 重新领取：

```text
claim L-goldbach-cut-ef83580acdbf0d5466265099
  -> 409 cut_inactive
```

又试登记表里同数学表述的任务：

```text
claim L-goldbach-wide-remainder-outer-floor
  -> 409 no_available_gap
claim --candidates L-goldbach-cut-ef83580... L-goldbach-wide-remainder-outer-floor
  -> 409 no_available_gap
```

结论：该题已被任务台关闭；只有维护者能重开或重发同表述任务。

## 2. 第一次候选集（用户原始指令）

`tasks --limit 20` 返回 `available: 1852`，前 20 个任务的
`active_claims` / `pending_verifications` 全为 0，积分 836–1713。

提交的候选集：

```text
L-goldbach-cut-5b1080c4c1c0b1cdb728ea78
L-goldbach-cut-546f72845d950eebca16af53
L-goldbach-cut-817b293c4e99171e74127c97
L-goldbach-cut-09d8bfd9fa93f75f4cd06f9c
L-goldbach-cut-dd027e79452c1b2684e08edd
```

desk 分配 `5b1080c4…`（869 分，0/0）。分析后确认它至少是
\(T=2n^6\) 上的哥德巴赫强度（见 [03](03-goldbach-hardness-5b1080.md)），
按 `missing_lemma` 释放：

```text
release missing_lemma
  -> Unfinished assignment returned to the desk.
```

并删除本地模板、切回 `main`、删除任务分支。

## 3. 用户要求“重新接任务”后的两次直接 claim

### 3.1 `c1ee253b`（844 分）

```text
claim L-goldbach-cut-c1ee253ba10fa2e0fe11b059
  -> assigned
```

读完冻结命题后确认它等价于开放题 `L-goldbach-bulk-off-coherence`
（见 [04](04-bulk-off-coherence.md)），按 `missing_lemma` 释放。

### 3.2 `88a1aa9c`（903 分）

```text
claim L-goldbach-cut-88a1aa9c0ef9ce0dd663f452
  -> assigned
```

确认是 Farey 末段 45% 尖锐筛上界，路线 README 自己标为 open
（见 [05](05-farey-45-percent.md)），按 `missing_lemma` 释放。

## 4. 自动分配：当前任务 `f76b5d`

```text
claim            # 无参数，desk 自动分配
  -> L-goldbach-cut-f76b5d2597727a3b925b510d
```

题目是 Johnston–Starichkova Lemma 3.2 的显式 Mertens 尾项。
**当前 lease 保留，未释放、未提交。**
详细路线与缺口见 [01](01-mertens-tail.md)。

## 5. 当前状态

- 未提交任何证明。
- 未推送任务分支、未创建 PR。
- `goldbach-work5` 当前在 `f76b5d` 的任务分支上；模板文件含 `sorry`，
  仅用于本地开发，不会提交。
- 公开仓库（本仓库）只含笔记，不含任务 Lean 文件或冻结命题原文。

## 6. 对“反复领取释放”的处理

研究台规则不鼓励反复领取释放。本轮的 claim/release 都是在用户明确要求
“重新接任务”之后进行的；每次释放前都先读冻结命题并核对了站内已验证模块，
不是为抢分而刷接口。当前 `f76b5d` 保留后不再换题，除非用户指示。
