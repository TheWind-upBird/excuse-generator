# Scenario: Standup with no progress / 站会上没进度可汇报

**Situation:** Standup is in [N] minutes. Yesterday's entry was "working on X." Today's entry would also be "working on X." You need to speak for 30 seconds without sounding like you did nothing.

**处境：** 还有 [N] 分钟开站会。昨天写的是"在做 X"，今天如果还写"在做 X" 就很难看了。需要说 30 秒，又不能听起来像啥也没干。

---

## The cadence trap / 站会节奏陷阱

Standup is a *rhythm check*, not a real status report. The trap: engineers feel they need "progress" every 24 hours. Real engineering doesn't work on a 24-hour cycle. Three-day bugs are normal. Design-phase days where you wrote nothing shippable are normal.

站会是节奏检查，不是真正的状态报告。陷阱在于：工程师觉得必须每 24 小时有"进展"。但真实工程不按 24 小时走。卡三天的 bug 很正常。一整天在设计阶段没产出代码也很正常。

**The healthy stance:** Report honestly. Name the *shape* of what you did, not pretend you closed tickets.

**健康姿态：** 诚实汇报。说清你在做什么形状的事，不要假装关了几个 ticket。

---

## Trigger phrases

- "standup in [N] minutes"
- "my yesterday and today are the same"
- "I need to say something at standup"
- "站会没得汇报"、"站会 blocker 写啥"、"again on same thing"

---

## Primary lines by situation

### → No real progress, still stuck / 真没进展，还在卡

**EN:**
> "Yesterday: continued on [X]. Narrowed [specific thing]; ruled out [specific thing]. Today: trying [next hypothesis]. Blocked if [specific condition] — in which case I'll pair with [person]."

**ZH：**
> "昨天：继续 [X]。缩小了 [某个点]，排除了 [某个点]。今天：试 [下一个假设]。如果 [具体条件] 触发就 block，那样会找 [某人] pair。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works:** Even with no ticket-closing progress, you can report shape: what you ruled out, what hypothesis is next, what would escalate. This is legitimate work and sounds like it.

---

### → Entire day on design / 一整天在设计阶段

**EN:**
> "Yesterday: design work on [X] — mapped the [something] and the data flow. Today: I'll socialize the design with [person] before I start coding, so the build goes cleanly."

**ZH：**
> "昨天：[X] 的设计 —— 梳理了 [某部分] 和数据流。今天：先把设计跟 [某人] 过一下再开始编码，避免后面返工。"

**Rule:** "Design work" is a legitimate standup report and you should feel zero apology for it. Jumping to coding without design is what creates the *next* standup-with-no-progress day.

---

### → Genuinely waiting on someone else / 真的在等人

**EN:**
> "Blocked on [specific thing from @person]. Pinged them [when]. Parallel work: [what you're doing instead]."

**ZH：**
> "被 [@某人] 的 [具体东西] 挡住。已经 ping 他 [时间]。并行在做：[替代工作]。"

**Rules:**
- Name the person. Silent "blocked on someone" sounds like avoidance.
- Always say what you're doing in parallel. If there's nothing to do in parallel, ping them harder.
- If you've been blocked for >2 days, escalate in standup itself: "I've been waiting 2 days — can someone help unblock?"

---

### → You genuinely lost the day to meetings / interrupt / life

**EN:**
> "Yesterday I got pulled into [X] and [Y] — didn't make progress on [ticket]. Today is a protected block; I'll have [concrete output] by EOD."

**ZH：**
> "昨天被 [X] 和 [Y] 拉走了 —— [ticket] 没进展。今天是保护时间，下班前给出 [具体产出]。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** Honest "lost the day to interrupts" is fine *once*. Twice in a week suggests calendar discipline problem. Three times is a pattern that needs a conversation with your manager.

---

### → You were sick / off / life happened

**EN:**
> "Off yesterday. Picking up on [X] today."

**ZH：**
> "昨天休息。今天接着做 [X]。"

**Rules:**
- No explanation needed. "Off" is enough.
- Do not apologize.
- If you're frequently sick / off and it's creating a pattern, that's a real conversation with your manager — not a standup issue.

---

### → Entire day reading the codebase / ramping up

**EN:**
> "Yesterday: read through [module] to understand [aspect]. Today: starting the implementation based on what I mapped."

**ZH：**
> "昨天：读 [模块] 代码，搞清楚了 [某个点]。今天：按照搞明白的部分开始实现。"

**Rule:** Reading code is work. New engineers especially under-report this and end up sounding unproductive when they're doing the most valuable thing possible.

---

## The vague trap / 含糊陷阱

The worst standup move is vague repetition:

**EN:** *"Still working on X. Nothing blocking. Same for today."*
**ZH：** *"继续 X。没啥 blocker。今天继续。"*

**Why it's bad:**
- Signals no thinking happened
- Invites "any specifics?" which then requires reactive specificity
- Repeated over days, becomes the definition of "this engineer is stuck but won't ask for help"

**The fix:** Even if you made no ticket-progress, there's always a specific thing to report: what you tried, what you ruled out, what you're trying next, what you learned.

---

## When someone asks for more detail / 被追问更细

**They ask:** "You've been on this for a while — anything blocking?"

If nothing is blocking in the formal sense:

**EN:**
> "Not blocked, just harder than I expected. I want to give it [today/until noon] to [specific attempt], then I'll ping [person] if it's not through."

**ZH：**
> "没 block，就是比预想难。想再给 [今天/到中午] 时间试 [具体方法]，不成就 ping [某人]。"

**Key:** Pre-commit to an escalation timeline. This converts "stuck" into "stuck with a plan."

---

## Do NOT use / 禁用

- ❌ Three standups in a row of "still working on X, nothing blocking"
- ❌ "Working on stuff" without naming the stuff
- ❌ Mentioning tickets you haven't touched to pad the update
- ❌ "Just small fixes" when you've been grinding on a bug
- ❌ Apologizing for a day off
- ❌ Making your update longer than 45 seconds (nobody cares)

- ❌ 连续三个站会说"继续 X，没 blocker"
- ❌ "在做一些事" 不说具体做啥
- ❌ 把没动过的 ticket 塞到 update 里凑字数
- ❌ 其实在苦战 bug 却说"小修小补"
- ❌ 为休息一天道歉
- ❌ update 超过 45 秒（没人想听）

---

## Meta-rule: standup is social grooming / 元规则：站会是社交梳理

Standup exists as much to maintain team awareness as to track work. Engineers who over-optimize for "sounding productive" at standup miss this. A standup where you honestly report "I'm stuck and here's my plan to unstuck" builds team trust faster than three standups of polished fake-progress.

站会的作用一半是团队互相知道现况，不全是任务追踪。过度优化"听起来有产出"的工程师错过了这一点。一次诚实的"我卡住了，这是我的自救计划" 比三次漂亮的伪进度汇报更能积累团队信任。
