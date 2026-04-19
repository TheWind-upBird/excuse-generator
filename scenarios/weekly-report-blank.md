# Scenario: Weekly report with nothing to write / 周报没东西写

**Situation:** It's Friday. You owe a weekly update. Looking back at the week, it feels like nothing shipped. You're about to write something mushy, regret it by Monday, then do it again next Friday.

**处境：** 周五了，欠一份周报。回头看这一周感觉啥也没出。正要水一份，下周一就会后悔；下周五又来一遍。

---

## Trigger phrases

- "weekly report with nothing to write"
- "weekly is due and I don't know what to put"
- "周报没东西写"、"这周感觉啥也没干"、"周汇总没得写"

---

## The root problem

"Nothing to write" almost always means one of three things:

| Underlying state | What the week actually was |
|---|---|
| **Quiet but productive** | Deep work on one thing that didn't ship yet |
| **Interrupt-saturated** | Lots of fire-fighting, no single deliverable |
| **Actually slow** | Blocked / sick / burned out / badly-scoped work |

Each needs a different report shape. Wrong diagnosis = wrong report.

---

## Shape A: Quiet but productive — deep work

Most common cause of "nothing to report" in engineering. You're actually doing the most valuable work, but it hasn't shipped yet so you don't feel it.

### Rewrite framing: report progress on state, not on outputs

**EN:**
> "This week on [project]: went deep on [specific area]. What's been learned: [non-obvious finding]. What's on deck for next week: [concrete unblock]."

**ZH：**
> "本周在 [项目]：深入看了 [具体部分]。新的理解：[非显然的结论]。下周要做的：[具体的突破点]。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Key move:** "Learned X" is a legitimate weekly output. Don't underreport learning.

### Example — what to say instead of "continued working on X"

**Bad:**
> "This week I continued working on the payment migration."

**Good:**
> "This week: mapped the full dependency graph between payment and 3 downstream services; found one dependency we didn't know about (notifications). Prototype migration script handles the known cases. Next week: handle the notifications dependency + test in staging."

The bad version is 9 words, tells nothing. The good version is 45 words, tells your manager exactly where you are and why the time was valuable.

---

## Shape B: Interrupt-saturated — no single deliverable

You've been pulled into 12 things. Nothing feels like a "project win." This is also legitimate work that's hard to report.

### Rewrite framing: aggregate the interrupts into categories

**EN:**
> "This week was interrupt-heavy: [N] hours on support escalations, [M] hours helping with [other team]'s integration, [K] hours on the [area] deprecation. Main project ([X]) moved slowly — continuing next week with protected time."

**ZH：**
> "这周被打断比较多：客户升级 [N] 小时，帮 [别的团队] 对接 [M] 小时，[领域] 的下线工作 [K] 小时。主线 [X] 进度慢 —— 下周 block 时间推进。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Why this is good:**
- Acknowledges reality (you weren't goofing off)
- Makes the interrupt cost visible (manager can decide if it should continue)
- Signals a mitigation ("protected time next week")

**Warning:** Don't use this shape if the week *wasn't* actually interrupt-heavy. Managers can triangulate from calendar + Slack.

---

## Shape C: Actually slow week — blocked / off / scoped wrong

Sometimes the truth is: you were blocked waiting on someone, or sick, or the work was scoped too large and you're still in the orientation phase. Don't dress this up as deep work.

### Rewrite framing: name it, then name the unblock

**EN:**
> "Honest framing: this week was slow on [X] — [specific reason: waiting on design review / recovered from illness / the task is bigger than the ticket suggested]. Plan to unblock: [concrete next step with who owns what]."

**ZH：**
> "直说：这周 [X] 进度慢 —— [具体原因：等设计评审 / 生病恢复 / 任务比 ticket 里写的大]。解锁计划：[具体下一步 + owner]。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Why honesty wins:**
- Managers notice when weekly reports consistently over-claim vs actual output. Over several weeks, this erodes trust more than a single honest slow week.
- Naming the unblock shows agency.
- If the reason is genuinely "I was sick" — that's a fine thing to say; you're a human.

---

## The universal weekly report skeleton

When in doubt, use this three-line structure:

```
This week:  [1 specific thing that happened, concrete]
Next week:  [1 specific thing planned, concrete]
Needs:      [1 ask — or "none"]
```

Three lines. No preamble. No apologies. Send it.

```
本周：     [发生了什么，具体]
下周：     [计划做什么，具体]
需要：     [要什么 —— 或 "没有"]
```

Managers prefer 3-line reports they can read in 10 seconds over 3-paragraph reports that bury the signal.

---

## Specific flavors of the "nothing happened" week

### I was onboarding / ramping up

**EN:** *"Onboarding week [N] of [N]. Read: [repos / docs]. Made: [first small PR / set up local env / identified first bug to claim]."*

Ramp-up is legitimate work. First 2 weeks at a job don't require shipping.

### I was pairing / helping others

**EN:** *"Pair-debugged [X] with @alice (fixed her P0). Reviewed 6 PRs. Unblocked @bob's migration script. My own work on [Y] moved slower."*

Helping is work. Report the helping.

### I wrote docs / cleanup / tests nobody asked for

**EN:** *"Spent time on unglamorous but overdue: added tests to [module] (coverage 32% → 68%), wrote [N]-page migration runbook. Main project ([Y]) moved incrementally."*

The unglamorous work gets undersold in weekly reports. It shouldn't.

### I attended a lot of meetings

**EN:** *"Heavy-meeting week — [N] hours in [project X] reviews + [role/team] syncs. Made decisions on [A] and [B]. Hands-on coding light."*

Meetings that produced decisions are outputs. Meetings that didn't, aren't — say so.

---

## What a manager actually wants to see in a weekly report

For context, what managers are looking for when skimming weekly reports:

1. **Is this person still on track?** (Yes/no signal, not vibe)
2. **Anything I need to unblock?** (They want to help if so)
3. **Are they aware of the state of their work?** (Vague reports = low confidence in the author)
4. **Anything I should escalate?** (Risk flags)

The skill's output should help you hit all four without over-explaining.

---

## Chinese workplace specific

### 中文周报的"形式主义陷阱"

Chinese workplace reports sometimes lean toward a longer "Key Highlights / Main Accomplishments / Open Issues / Plan for Next Week" 4-section template. Managers often prefer shorter. If your team accepts short reports, use short. If the team expects the 4-section template, fill each section with 1 specific sentence:

```
本周重点：   [一句具体的]
主要进展：   [一句具体的，不重复"重点"]
问题 / 风险：[一句，或"无"]
下周计划：   [一句具体的]
```

Four sentences. Better than four paragraphs of "继续推进...".

---

## Do NOT use / 禁用

- ❌ "本周按计划推进" without specifics
- ❌ "Continued working on [project]" as the entire entry
- ❌ Copy-pasting last week's entry with a date change
- ❌ Listing meeting attendance as output (unless meetings produced decisions)
- ❌ Over-claiming ("delivered X" when X is 40% done)
- ❌ Apologizing in the report ("sorry for the slow week")

- ❌ "本周按计划推进" 无具体
- ❌ 整个 entry 只写"继续做 X"
- ❌ 复制上周的改个日期
- ❌ 把开会数当产出（除非会开出了决策）
- ❌ 过度 claim（X 做了 40% 却说"完成了 X"）
- ❌ 周报里道歉（"本周进度慢，抱歉"）
