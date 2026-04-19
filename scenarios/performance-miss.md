# Scenario: Performance target missed / 性能没达标

**Situation:** You built the feature. It works. It's too slow. The latency budget, throughput target, memory ceiling, or cost goal was missed. Someone wants an explanation and a plan.

**处境：** 功能做了，能跑，太慢。延迟预算、吞吐、内存上限、成本目标之一没达到。被要求解释和给计划。

---

## Trigger phrases

- "our P99 is [N]ms over target"
- "benchmark result is disappointing"
- "memory usage is higher than expected"
- "throughput is below the spec"
- "cost per request is too high"
- "性能没达标"、"延迟太高"、"跑不过预算"

---

## First: is the target realistic? / 先查 target 是否合理

Before accepting the miss, verify:

| Check | Why |
|---|---|
| Is the target documented? | Unwritten targets can be negotiated |
| What hardware / data shape was the target set for? | Maybe yours differs |
| Did the target include the current feature scope? | Scope often grows but target doesn't |
| Is the benchmark measuring the right thing? | P95 vs P99, warm vs cold, etc. |
| Is production data different from benchmark data? | Always check |

If the target is unrealistic or stale, the "excuse" is actually re-negotiating the target. That's legitimate engineering.

如果目标本身不合理或过时，"借口"其实是重新谈目标。这是正当工作。

---

## Primary lines by audience

### → PM (humble + scope reframe)

**EN:**
> "Current benchmark shows [actual] vs target [target]. I see three paths: (1) ship as-is and monitor in prod, (2) spend [N] days on [specific optimization] and likely hit target, (3) renegotiate the target if the current value is acceptable for launch. What's the priority?"

**ZH：**
> "当前 benchmark 是 [实际值]，目标 [目标值]。三条路：(1) 按现状上线，prod 监控；(2) 再花 [N] 天做 [具体优化]，大概率达标；(3) 如果现值对首发够用，我们重新谈目标。你定优先级。"

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why:** Converts "we missed" into "here are your options." PMs appreciate being given the trade-off explicitly.

---

### → Tech Lead (humble + technical specifics)

**EN:**
> "P99 is [X]ms, target [Y]ms. Flamegraph shows [% in specific function]. Two levers: (a) cache [thing] — projects to ~[Z]ms improvement; (b) batch [other thing] — projects to ~[W]ms. Going with (a) first since the cache invalidation is bounded."

**ZH：**
> "P99 是 [X] ms，目标 [Y] ms。Flamegraph 显示 [具体函数占比]。两条路：(a) 缓存 [东西] —— 预计降 [Z] ms；(b) 批处理 [另一个] —— 预计降 [W] ms。先做 (a)，缓存失效可控。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** With TLs, specificity = credibility. "It's slow" = 0 points. "P99 is 340ms, 60% of that is DB" = senior engineer.

---

### → Exec (corporate + action)

**EN:**
> "Current performance is [actual] vs [target]. Primary cause: [one-phrase]. Remediation underway — expect target met by [date]. No customer impact from the gap."

**ZH：**
> "当前性能 [实际] vs 目标 [目标]。主要原因：[一句话]。优化进行中，预计 [日期] 达标。当前差距对用户无影响。"

**Rule:** Only claim "no customer impact" if you've actually checked. Otherwise you're walking into trouble.

---

## Common performance-miss framings

### → "Production data shape differs from benchmark data"

**EN:** *"Benchmark used synthetic data with even distribution. Production data is heavily skewed — the hot keys are dominating. Re-running with realistic distribution."*

**ZH：** *"Benchmark 用的是均匀分布的合成数据。线上数据严重倾斜，热 key 主导延迟。用真实分布在重跑。"*

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥🔥 · Fit ✅

**Rule:** Use only if you can show the data shape difference. Otherwise it's 🔥🔥🔥🔥 when someone reads the benchmark spec.

---

### → "Downstream dependency is the bottleneck"

**EN:** *"Profile shows 70% of latency is in [downstream service]. Our code is [N]ms; we're at the mercy of them. Options: wait for their optimization, cache their results, or move the calculation upstream."*

**ZH：** *"Profile 显示 70% 的延迟在 [下游服务]。我们自己的代码只有 [N] ms。要么等他们优化，要么缓存他们的结果，要么把计算前移。"*

**Ratings:** Believability ⭐⭐⭐⭐⭐ (with profile attached) · Backfire 🔥 · Fit ✅

---

### → "We need to buy hardware / scale up" (the expensive answer)

**EN:** *"Code-side optimizations have diminishing returns. The target is achievable with [N]% more [CPU / memory / instances], which costs [$X]/month. Alternatively we re-baseline the target to match current hardware."*

**ZH：** *"代码侧优化收益递减。加 [N]% [CPU / 内存 / 实例] 可以达标，月成本 [$X]。或者把目标重新校准到当前硬件水平。"*

**Rule:** This is a real option. But always present with the re-baseline alternative — never make it sound like "just give me more machines."

---

### → "Target was set before current scope"

**EN:** *"The P99 target was set when this endpoint did [A]. It now does [A + B + C]. Current performance is actually good relative to what it does — but the target predates the scope growth."*

**ZH：** *"P99 目标是在这个接口只做 [A] 的时候定的。现在它做 [A + B + C]。当前性能和它实际工作量相比还不错，但目标是老的，没跟上范围扩张。"*

**Risk:** Only use if the scope growth is documented. Otherwise you're saying "I added stuff and now it's slower."

---

## When they push back / 被追问应对

**They ask:** "How did you not catch this earlier?"

**EN:**
> "Fair. My benchmark setup didn't include [realistic condition]. I'm adding it to the standard perf test so we catch this class of miss at CI time next time."

**ZH：**
> "说得对。我的 benchmark 没包含 [真实情况下的条件]。我会把它加进标准性能测试，以后 CI 时就能抓到这类问题。"

**They ask:** "How confident are you in the fix timeline?"

Grade your confidence honestly.

**EN:**
> "High confidence for the cache path — known pattern, 2 days. Medium confidence for the batching — novel territory, 4 days or we drop it and accept the [partial] improvement."

**ZH：**
> "缓存那条路置信度高 —— 成熟模式，2 天。批处理置信度中等 —— 新领域，4 天，或者放弃只拿到 [部分] 优化。"

---

## Red flags in your own reasoning / 自查信号

Before using any performance excuse, check whether you're about to make these common self-deceptions:

- *"It's just a [buffer / cache / queue] away from being fine."* — famous last words
- *"We can optimize later."* — usually becomes never
- *"The benchmark is probably wrong."* — maybe, but check before claiming
- *"Most users won't hit the slow path."* — depends on what most means

If you catch yourself saying any of these, push back on yourself before pushing back on the reviewer.

说出这些话前先自查：
- *"加一个缓存就好了"* —— 临终遗言排行榜
- *"以后再优化"* —— 通常变成"永远不优化"
- *"benchmark 估计不准"* —— 也许，但先验证
- *"大部分用户不会走慢路径"* —— "大部分"是多少？

---

## Do NOT use / 禁用

- ❌ "Premature optimization is the root of all evil" — not a defense for missing a target
- ❌ "It's slow but it's correct" as a complete answer to a perf question
- ❌ Blaming the benchmark without re-running with fixes
- ❌ "We'll optimize in v2" when there's no v2 ticket
- ❌ "Most of the latency is network" without a breakdown
- ❌ Hiding the actual numbers

- ❌ "过早优化是万恶之源" —— 不是没达标的挡箭牌
- ❌ 把"慢但是对"当作完整回答
- ❌ 没重跑带修复的 benchmark 就说 benchmark 不准
- ❌ "v2 再优化" 但 v2 根本没 ticket
- ❌ 没 breakdown 就说"大部分在网络"
- ❌ 把真实数字藏起来
