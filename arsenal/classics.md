# Arsenal: Classics / 经典借口

50 battle-tested excuses across 9 families. Each is **fuel** — fold into a specific claim with concrete detail; raw it rarely lands.

---

## Usage rules

1. Every entry has a default `⭐` (believability) and `🔥` (backfire). Context moves both.
2. Never use two classics with the same person in a rolling 30 days.
3. Classics get stronger with a link or receipt, weaker without.

---

## 1. External cause / 归咎外部

| # | Line (EN / ZH) | ⭐ | 🔥 | When it lands / bombs |
|---|---|---|---|---|
| 1 | Works on my machine / 我这边好的 | ⭐⭐ | 🔥🔥🔥🔥 | OK when asking for cross-env help. Bombs when closing a QA bug. |
| 2 | Known issue in [library] v[X] / [库] 的已知问题 | ⭐⭐⭐⭐⭐ with link | 🔥 | Bombs when "upstream" is a teammate. |
| 3 | Transient network error / 网络抖动 | ⭐⭐ | 🔥🔥🔥 | Needs evidence. Repeated → they know it's you. |
| 4 | Vendor silently changed response schema / 第三方悄悄改了返回 | ⭐⭐⭐⭐ | 🔥🔥 | Have changelog or old/new payload. |
| 5 | Turns out it was DNS / 还是 DNS | ⭐⭐⭐⭐ | 🔥 | Meme-strong; only if true. |
| 6 | Infra team hit a problem with [X] / 运维那边出问题 | ⭐⭐⭐ | 🔥🔥🔥🔥 if wrong | Verify before publicly deflecting. |
| 7 | TLS cert rolled / 证书过期 | ⭐⭐⭐⭐ | 🔥 | Easy to verify. |
| 8 | Hit [service] rate limit / 撞限流 | ⭐⭐⭐⭐ | 🔥 | — |

## 2. Historical / 归咎历史

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 9 | Legacy code / 祖传代码 | ⭐⭐⭐⭐ | 🔥 when truly pre-you / 🔥🔥🔥🔥 if you wrote it last quarter | ZH carries a "shrine you don't touch" weight EN lacks. |
| 10 | Historical reasons / 历史原因 | ⭐⭐⭐ | 🔥🔥 | Nobody asks *which* reasons. That's why it works. |
| 11 | Predates our ADR process / ADR 之前的决定 | ⭐⭐⭐⭐ | 🔥 | Only if team has ADRs. |
| 12 | Tech debt in [area] / [领域] 的技术债 | ⭐⭐⭐ | 🔥🔥–🔥🔥🔥 | 🔥🔥🔥 if retroactively invoked (no pre-existing ticket). |
| 13 | From the [old framework] era / [老框架] 时代遗留 | ⭐⭐⭐⭐ | 🔥 | Old stacks get automatic credibility. |
| 14 | Original author has moved on / 原作者离职 | ⭐⭐⭐⭐ | 🔥 | — |
| 15 | Ancient / 上古代码 | ⭐⭐⭐⭐⭐ | 🔥 | Nobody challenges "ancient." |

## 3. Configuration / 配置

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 16 | Flag was off in [env] / flag 在 [环境] 是关的 | ⭐⭐⭐⭐⭐ | 🔥 | Most common true cause. |
| 17 | [VAR] wasn't set on the node / 节点上没设 [VAR] | ⭐⭐⭐⭐ | 🔥 | — |
| 18 | Staging ↔ prod drift on [X] / staging/prod 对不齐 | ⭐⭐⭐⭐ | 🔥 | — |
| 19 | Stale cache / 缓存没清 | ⭐⭐⭐⭐ | 🔥 | — |
| 20 | Config pushed but didn't propagate / 推了没下发 | ⭐⭐⭐⭐ | 🔥 | — |

## 4. Concurrency / 并发

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 21 | Race condition / 并发问题 | ⭐⭐⭐ | 🔥🔥🔥 | Overused. Senior engineer will ask for the interleaving. |
| 22 | Deadlock on [resource] / [资源] 上死锁 | ⭐⭐⭐⭐ | 🔥 | OK if you can name the two orderings. |
| 23 | Retries amplified downstream slowness / 重试把慢放大了 | ⭐⭐⭐⭐ | 🔥 | — |
| 24 | Thundering herd on [event] / [事件] 触发 thundering herd | ⭐⭐⭐⭐ | 🔥🔥 | — |
| 25 | Head-of-line blocking in [queue] | ⭐⭐⭐⭐ | 🔥🔥🔥 if you can't explain it | Keep only if you understand the mechanism. |

## 5. Data / 数据

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 26 | Prod data skewed vs benchmark / 分布不一样 | ⭐⭐⭐⭐ | 🔥🔥 | Show it. |
| 27 | A hot key is dominating / 热 key | ⭐⭐⭐⭐ | 🔥 | — |
| 28 | Schema drift between envs / schema 不一致 | ⭐⭐⭐⭐ | 🔥 | — |
| 29 | Corner case in input validation / 校验漏 corner case | ⭐⭐⭐⭐ | 🔥 | — |
| 30 | Migration didn't account for pre-2022 rows / 老行没处理 | ⭐⭐⭐⭐⭐ | 🔥 | — |

## 6. Timing / 时机

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 31 | Got pulled into [incident / interview / escalation] / 被拉走 | ⭐⭐⭐⭐⭐ when specific | 🔥 | Name the interrupt. |
| 32 | Ship-to-review turnaround was long / review 周期慢 | ⭐⭐⭐ | 🔥🔥 | — |
| 33 | Reviewer in [timezone] / reviewer 在 [时区] | ⭐⭐⭐⭐ | 🔥 | Structurally true. |
| 34 | [Person] was OOO during the window / 关键窗口 OOO | ⭐⭐⭐⭐ | 🔥 | — |
| 35 | Meeting-heavy week / 会多 | ⭐⭐⭐ | 🔥🔥 | Too common to be strong. |

## 7. Spec / 需求

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 36 | Spec didn't specify [case] / spec 没说 | — | — | Must quote the ambiguous passage. See [blacklist.md](../blacklist.md). |
| 37 | Not in acceptance criteria / 验收标准没这条 | ⭐⭐⭐⭐ | 🔥 | — |
| 38 | Requirements shifted mid-sprint / sprint 中需求变了 | ⭐⭐⭐⭐ | 🔥🔥 | Needs paper trail. |
| 39 | De-prioritized from P0/P1 / 被降级 | ⭐⭐⭐⭐ | 🔥 | — |
| 40 | Out of scope for this PR / sprint / 范围之外 | ⭐⭐⭐⭐ | 🔥 | — |

## 8. Self-admit / 自我化解

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 41 | Rookie mistake — won't happen again / 新手错误 | ⭐⭐⭐⭐⭐ | 🔥 | Very disarming. |
| 42 | I overengineered this — simplifying / 我搞复杂了 | ⭐⭐⭐⭐⭐ | 🔥 | — |
| 43 | I was overly optimistic on the estimate / 估得太乐观 | ⭐⭐⭐⭐⭐ | 🔥 | — |
| 44 | Went too simple — adding [guard/test] / 做得太简单了 | ⭐⭐⭐⭐⭐ | 🔥 | — |
| 45 | Should have raised this earlier / 该早点提 | ⭐⭐⭐⭐⭐ | 🔥 | Universal forgiveness unlock. |

## 9. Zoom out / 拉高

| # | Line | ⭐ | 🔥 | Notes |
|---|---|---|---|---|
| 46 | Deliberate tradeoff — chose [X] over [Y] / 刻意取舍 | ⭐⭐⭐⭐ | 🔥 | — |
| 47 | Not the bottleneck — [other] is / 不是瓶颈 | ⭐⭐⭐⭐ | 🔥 | Needs flamegraph. |
| 48 | Amdahl's law / 阿姆达尔定律 | ⭐⭐⭐⭐⭐ with numbers | 🔥 | — |
| 49 | CAP / PACELC trade-off / CAP 取舍 | ⭐⭐⭐⭐ | 🔥🔥🔥 if no partition | Only applies under partition. |
| 50 | Premature optimization / 过早优化 | ⭐⭐⭐ | 🔥🔥🔥 if used to dodge a benchmark failure | Not a defense against perf miss. See [performance-miss.md](../scenarios/performance-miss.md). |

---

## Deployment rules

1. Identify the family the situation fits → pull 1–2 lines from that column.
2. Specialize with names, versions, numbers from the user's actual context.
3. Adjust ⭐/🔥 up for receipts (link / changelog / log / ticket), down for vagueness.
4. Cross-check against [blacklist.md](../blacklist.md).
5. Output with an explicit pushback plan — classics attract follow-up questions.
