# Scenario: Requirement mismatch / 需求理解错了

**Situation:** You built what you thought was asked. PM says "that's not what I meant." Now there's a gap between what shipped (or was demoed) and what they expected.

**处境：** 按自己的理解做了。PM 说"不是这个意思"。交付/demo 和对方预期之间有 gap。

---

## First: who's fault is it (really)? / 先问：到底是谁的锅

Before generating any excuse, classify honestly:

| Reality | % of real cases |
|---|---|
| Spec was genuinely ambiguous + you asked + got incomplete answer | 15% |
| Spec was ambiguous, you built without asking | 35% |
| Spec was clear, you misread | 25% |
| PM changed their mind and is rewriting history | 20% |
| Genuine miscommunication with no single fault | 5% |

Different quadrants need different moves. An excuse optimized for "your fault" fails when it's "PM changed their mind."

不同象限要不同的处理。给"你的锅"的借口套到"PM 改主意"上就翻车了。

---

## Trigger phrases

- "PM said it's not what they wanted"
- "I thought the spec meant X but they wanted Y"
- "the requirements weren't clear"
- "需求没说清"、"做完了不对"、"PM 说不是这个意思"

---

## Primary lines by case

### Case A: Spec genuinely ambiguous + you asked / 真有歧义且你问过

**EN:**
> "I interpreted [passage] as [my interpretation]. Checking back — I raised the question in [channel/thread] on [date] and got [what you got]. If the intent was [their new interpretation], I'll adjust — we might want to update the spec so this is clear for the next person."

**ZH：**
> "我把 [原文] 理解成 [我的理解]。回头查 —— 我在 [频道/线程] 于 [日期] 提过这个问题，得到的回复是 [当时的回复]。如果实际想要 [他们现在的意思]，我调整 —— 顺便建议更新一下 spec，避免下个同事再踩。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ (with receipts) · Backfire 🔥 · Fit ✅

**Why:** Evidence + constructive suggestion = solid. PMs respect engineers who document questions.

---

### Case B: Spec ambiguous but you didn't ask / 没问就做了

**EN:**
> "Looking back, that passage could've been read both ways and I went with one read. Should have raised it before I built. I can pivot to [their intended version]; estimate is [N] days for the delta."

**ZH：**
> "回头看那段话确实能两种理解，我挑了其中一种就做了，应该先问的。我转到 [他们想要的版本]，delta 大概 [N] 天。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why:** Owning the "didn't ask" is what makes this land. Pretending the spec was fully clear to you in the first place would be a lie; pretending the spec was unusable would be unfair.

---

### Case C: Spec was clear, you misread / 需求清楚你读错了

**EN:**
> "That's on me — I misread the spec. I took [passage] to mean [X] but the spec actually says [Y]. Pivoting now. Revised estimate: [date]."

**ZH：**
> "这是我的问题 —— 我 spec 读错了。我把 [原文] 理解成 [X]，但 spec 其实说的是 [Y]。现在调整，新 ETA：[日期]。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** Fast ownership is the career-preserving move. Trying to frame this as ambiguous when the spec is clear is caught in one reading.

---

### Case D: PM is retroactively changing requirements / PM 改主意但说你理解错了

This is the most delicate. You have to push back without calling them a liar.

**EN:**
> "I want to make sure we're in sync. What I built matches my read of [original spec passage / meeting notes from [date]]. If the requirement has shifted to [new version], that's fine — I can pivot — but I want to mark this as a scope change in the tracker so we can track the time impact."

**ZH：**
> "我想确认一下。我做的东西和 [原 spec 原文 / [日期] 会议记录] 我理解的一致。如果需求现在变成 [新版本]，可以 —— 我调整 —— 但想在 tracker 里记为范围变更，方便追踪时间影响。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ (with receipts) · Backfire 🔥🔥 (can annoy the PM) · Fit ✅

**Why:** Records the scope change as a scope change. Without this, the "I misunderstood" framing lives in PM's head and hurts you at review time. Needs to be done without aggression — citing documents, not intent.

**Hard rule:** Only use if you actually have the receipts. Pulling this move without documentation is 🔥🔥🔥🔥 — looks like you're rewriting history to dodge.

---

## The "spec wasn't clear" risk / "需求不清"的风险

This is one of the most misused excuses in software. It's acceptable only when:

1. You can quote the ambiguous passage
2. You raised the question in writing before building
3. You explicitly did not receive a clear answer

All three. Otherwise use Case B framing ("I should've asked").

---

## When they push back / 被追问应对

**They ask:** "Why didn't you ask if it was unclear?"

If true, own it:
> "Fair. I thought I understood it. In hindsight, I should have written back my interpretation before building. Adding that to my default process for this class of ticket."

> "说得对。我当时以为理解了。事后看应该把我的理解先写回去 confirm。这类 ticket 默认流程里加上这一步。"

**They ask:** "How do we avoid this next time?"

Offer a concrete process change.

> "Three things: (1) I'll restate the spec in my own words in the ticket before I start, (2) I'll demo the in-progress version at [milestone] instead of only at the end, (3) For ambiguous-looking passages I'll flag them explicitly."

> "三件事：(1) 开工前在 ticket 里用我自己的话复述 spec；(2) 在 [中间节点] demo 一次，不是只在结束时 demo；(3) 看起来有歧义的段落我主动 flag。"

**They ask:** "Can you ship what I actually wanted by Friday?"

Scope it honestly. Don't overcommit to recover face.

> "Let me check — if it's [small delta], yes. If it's [larger delta], I'd need [realistic time] or we'd be shipping two weeks late instead of one."

> "我看一下 —— 如果是 [小 delta]，可以。如果是 [大 delta]，需要 [真实时间]，不然不是晚一周是晚两周。"

---

## Backup framings / 备选说法

### Deflective — process failure (only if true)

**EN:** *"This is a documentation gap we should close — the spec on [area] is old and doesn't cover the edge cases that came up. I'm going to draft an update."*

**ZH：** *"这是一个文档缺口 —— [领域] 的 spec 是老的，不覆盖我们遇到的边界情况。我来写更新版。"*

**Rule:** Turning an ambiguity into "let me improve the docs" is a positive move. Only valid if you actually write the docs.

---

### Humble — invite a midway checkpoint going forward

**EN:** *"For tickets this size, I'd like to add a mid-point review — I demo what I've built, you confirm it matches intent. That way we don't rediscover a mismatch at the end."*

**ZH：** *"这种规模的 ticket，我想加一个中间节点 —— 我 demo 半成品，你确认方向对。这样不会到最后才发现偏了。"*

---

## Do NOT use / 禁用

- ❌ "The spec was ambiguous" without quoting the passage
- ❌ "You never told me X" when X was in the written spec
- ❌ Blaming the designer / PM for writing a bad spec in a public channel
- ❌ Arguing that your interpretation was more "correct"
- ❌ "I did exactly what the ticket said" in a tone that implies the ticket was stupid
- ❌ Silently rebuilding without clarifying what the requirement actually is

- ❌ 说"需求不清"但不贴原文
- ❌ 书面 spec 里明明有的东西说"你没告诉我"
- ❌ 公开频道里指责 PM / 设计师 spec 写得差
- ❌ 硬辩自己的理解"更对"
- ❌ 用那种"我完全照 ticket 做的"的语气，暗示 ticket 写得蠢
- ❌ 不确认需求到底是什么就默默重做
