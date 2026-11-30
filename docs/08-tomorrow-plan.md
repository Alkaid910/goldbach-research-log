# 08 · 跨会话保留与明天继续

**结论：可以保留 lease，明天接着干，不需要归还，也不需要续租。**

## 当前状态（2026-11-30 22:2x）

```text
Task:  L-goldbach-cut-f76b5d2597727a3b925b510d (prove)
State: working
Branch: goldbach/L-goldbach-cut-f76b5d.../b21a1150
```

- lease 文件在 `goldbach-work5/.git/goldbach-lease.json`（私有，勿打印/复制/删除）；
- 领取回执的 `expires_at` 是 `253402300799`，即 9999-12-31，实际上没有截止时间；
- 研究台规则：领取后研究阶段无截止时间，无需续租，可以跨会话继续；
- 未提交、未推送任务分支、未创建 PR。

## 保留期间必须遵守

1. **不要**运行 `python tools/goldbach.py release`（会归还题目）。
2. **不要**在同一个 GitHub handle 下再 `claim` 别的题（同一 handle 只允许 1 个未提交租约）。
3. **不要**删除或移动 `goldbach-work5` 目录；lease token 与任务分支都在里面。
4. **不要**把任务分支推到公开 fork 或创建 PR；提交前保持保密。
5. 不要把 `.git/goldbach-lease.json` 的内容贴到聊天、日志或公开仓库。

## 明天恢复步骤

```sh
cd /Users/a1-6/Documents/deepseek-harness/default-workspace/goldbach-work5
export XDG_STATE_HOME=/Users/a1-6/Documents/deepseek-harness/default-workspace/.state
export ELAN_HOME=/Users/a1-6/Documents/deepseek-harness/default-workspace/.elan-home
export PATH=$ELAN_HOME/bin:$PATH

python3 tools/goldbach.py status          # 应显示 State: working
git branch --show-current                 # 应是 goldbach/L-goldbach-cut-f76b5d.../b21a1150
```

如果 `status` 显示 `working`，直接继续；如果显示 `expired`/`released`，先不要重新 claim，
先检查 `.git/goldbach-lease.json` 是否还在，再决定是否用 `release --recover` 或联系维护者。

## 下一步工作项

1. **精确化缺口**：把 Büthe 2018 的 `[10^12,10^19]` 显式 θ 界拆成可核验的子命题
   （分段的有限素数计数 + 显式公式 + 零点验证），评估每一段能否用站内已有的
   `ZetaTruncatedExplicitPsi` / `ZetaZeroCountExplicit` 等模块接上。
2. **先做不依赖 Büthe 的分带**：`10^13–10^15`、`10^15–10^19` 等 cut 若其前提中
   只有 BKLNW/Axler 而没有 Büthe，可先尝试装配并记录。
3. **检查替代输入**：BKLNW 2021 的 ψ 界是否能覆盖 `[10^12, e^40]`；若其表格起点
   可以下移，可能绕开 Büthe。
4. **保持公开日志更新**：每完成一个子命题或确认一个缺口，就更新本仓库对应文档，
   不发布任务 Lean 文件本身。
