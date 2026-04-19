# Scenario: Estimation miss / 估短了

**Situation:** You estimated X days. It will take 2X. You're being asked to explain the delta. Separate from `deadline-missed` because here the focus is on the *estimate itself* — your reliability as a forecaster.

**处境：** 估了 X 天，实际要 2X。被追问 delta 的原因。和 `deadline-missed` 的区别在于：这里重点不是"晚了"，是"你估得准不准"。

---

## The career dimension / 职业维度

Estimation accuracy is one of the very few metrics managers quietly track on engineers. One bad estimate per quarter is noise. A pattern is a career signal.

估工时准确度是管理者默默记录的少数几个工程师指标之一。一次估偏是噪声。一季度三次以上是模式，是职业信号。

**This scenario's excuse quality matters less than demonstrating awareness of the pattern.**

这个场景里，借口说得多好重要性低 —— 更关键的是你表现出对"自己估不准"这件事有意识。

---

## Trigger phrases

- "I said 3 days and it's going to be a week"
- "my estimate was way off"
- "how did this go from 2 points to 8"
- "估短了"、"预估不准"、"远比预想的复杂"

---

## Primary lines by audience

### → PM (humble + specific cause)

**EN:**
> "My 3-day estimate was wrong — this is a 5-day task. Specific reason: [e.g., I didn't account for the migration of the existing records]. Sorry for the miss. Revised ETA: [date]."

**ZH：**
> "我估 3 天是错的 —— 实际是 5 天的活。具体原因：[e.g., 没算历史数据迁移]。抱歉估偏了。新 ETA：[日期]。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why the specific cause matters:** "I just underestimated" is a non-answer. A specific cause ("didn't account for backfill") shows you understand *how* you got it wrong, which is the only way you get it right next time.

---

### → Tech Lead (humble + calibration frame)

**EN:**
> "Estimate was 3d, actual is going to be ~5d. I think I systematically underweight [integration testing / schema migration / flaky-CI recovery]. Adding a multiplier for these next time."

**ZH：**
> "估 3 天，实际 ~5 天。我发现自己会系统性低估 [集成测试 / schema 迁移 / CI 抖动处理] 的时间，以后这部分加个系数。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works with TLs:** You're showing meta-awareness. TLs care more about "will you get better" than about "were you right."

---

### → Exec (corporate + bounded)

**EN:**
> "[Feature] will land [new date] instead of [old date]. Revised estimate already reflected in the tracker. No customer-facing change."

**ZH：**
> "[功能] 将在 [新日期] 上线，原定 [老日期]。tracker 已更新。无线上影响。"

**Rule:** Execs want the new date. They don't want to hear about estimation discipline. That conversation is with your manager, not them.

---

## The "estimation autopsy" template / 估工时复盘模板

When a senior engineer or manager asks "what happened with your estimate?", produce this:

```
Original estimate: [N] days
Actual: [M] days
Delta: +[X]

What I missed:
  - [concrete thing 1]
  - [concrete thing 2]

Pattern (if any):
  [e.g., "I consistently underestimate database migration tasks"]

Calibration for next time:
  [e.g., "Add 50% buffer when the task involves schema changes on tables > 1M rows"]
```

Keep it factual, short, and action-oriented. This document often becomes a reputation *asset* because most engineers don't bother.

保持事实、简短、有行动。这个文档往往会成为你的口碑资产，因为大部分工程师根本不会写这个。

---

## Common estimation-miss causes — honest labels

| What actually happened | Honest framing | Risky framing (avoid) |
|---|---|---|
| Didn't think about testing time | "didn't account for test coverage requirements" | "CI was slow" |
| Didn't think about review turnaround | "didn't account for review cycle time" | "reviewer was slow" |
| Scope genuinely changed | "scope expanded after kickoff" | (safe, but need evidence) |
| Hit unknown technical territory | "this class of problem was new to me" | "turned out to be really complex" |
| Was optimistic / lazy when estimating | "I estimated without fully reading the spec" | "the spec was ambiguous" (see [blacklist.md](../blacklist.md)) |
| Interrupted by other work | "I underestimated my load this sprint" | "got pulled into [other thing]" (OK if true) |
| Estimated alone, complexity emerged | "a second pair of eyes would have caught this at estimation" | (very safe) |

---

## When they push back / 被追问应对

**They ask:** "Why did you estimate 3 days if it's actually a week?"

Don't get defensive. Show the mechanism.

**EN:**
> "I estimated based on the happy path. Once I got into it, [specific thing] added real work I hadn't mapped. I'm going to start breaking down tasks to sub-day granularity before committing to multi-day estimates."

**ZH：**
> "我是按 happy path 估的。进去之后 [具体的某个点] 加了我没规划的工作量。今后多天估值之前会先拆到小于一天的粒度。"

**They ask:** "How do I trust your future estimates?"

Face it head-on. Do not reassure vaguely.

**EN:**
> "Two ways: I can share my estimate breakdown when I commit to dates — so you see the assumptions — and I can name which class of tasks I tend to underestimate so we can buffer them."

**ZH：**
> "两个办法：承诺日期的时候我把 breakdown 给你看，你能看到我的假设；以及我会主动说我估不准的那类任务，我们一起加 buffer。"

---

## Repeated estimation misses / 连续估偏

If this is your 3rd miss this quarter, the problem isn't the excuse — it's the pattern. The skill will flag this.

**The honest play:**

**EN:**
> "Third miss this quarter. The pattern isn't random — I think I [specific systematic issue: estimate alone, don't break down enough, etc.]. I'd like to try [concrete process change] for the next estimate and have you spot-check."

**ZH：**
> "这是我这个季度第三次估偏。这不是随机 —— 我觉得我 [具体的系统性问题]。下一次估工时想试 [具体的流程改动]，请你帮我 spot-check 一下。"

**Why:** Proactively addressing a pattern before your manager has to is career-positive. Letting them raise it first is career-negative.

---

## Do NOT use / 禁用

- ❌ "It was more complex than I thought" — with nothing more specific
- ❌ "Ambiguous requirements" without the ambiguous text quoted
- ❌ "Interrupted by other work" without saying by what
- ❌ "Unknown unknowns" more than once per quarter
- ❌ "This always happens" (implies you don't learn)
- ❌ Blaming the ticket description for being vague if you accepted it

- ❌ "比我想的复杂" + 不给具体原因
- ❌ "需求模糊"但没给出模糊的原文
- ❌ "被其他事情打断" 但不说被什么打断
- ❌ 一季度超过一次的"未知的未知"
- ❌ "每次都这样" (暗示你没进步)
- ❌ 抱怨 ticket 描述不清但你当时接了这个 ticket
