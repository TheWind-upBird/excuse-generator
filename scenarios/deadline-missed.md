# Scenario: Deadline missed / 延期

**Situation:** You committed to a date. You won't hit it. You need to communicate this without burning trust.

**处境：** 承诺了一个时间，赶不上了，得在不把信任烧光的前提下告知。

---

## Trigger phrases

- "I promised Friday and it's Thursday"
- "the deadline is tomorrow and I need more time"
- "PM is going to ask when"
- "延期"、"赶不上"、"时间不够"

---

## The Golden Rule / 金规则

**Report a deadline slip before the deadline, not after.**

**在 deadline 之前报延期，不是之后。**

A slip reported Thursday for a Friday deadline is a minor inconvenience. The same slip reported Saturday morning is a trust event. Time the message right and half the problem is solved.

周四报周五的延期是小事。周六早上报周五的延期是信任事件。时机对了一半问题就解决了。

---

## Primary lines by audience / 各对象推荐主线

### → PM (humble + bounded)

**EN:**
> "Heads up before I lock in an ETA — I'm not going to make Friday. Current best estimate is Tuesday. Here's what's left: [1-line scope]. If you want me to cut scope to hit Friday, I can do [minimal version]; let me know."

**ZH：**
> "先同步：周五赶不上了，目前估到下周二。剩下的工作是 [一句话说完]。如果你想周五必须出，可以砍成 [最小版]，你定。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works:** Gives PM a real choice (miss date vs cut scope) instead of just delivering bad news. Puts them in control of the tradeoff.

---

### → Tech Lead (humble + specific cause)

**EN:**
> "Tracking toward a Tuesday finish, not Friday. Root cause of the slip: [specific — underestimated migration complexity / hit an unknown third-party limit / refactor was deeper than scoped]. Lessons for my next estimate: [one-liner]."

**ZH：**
> "会到下周二才完成，不是周五。延期的主要原因：[具体原因]。下次估工时要记住 [教训]。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** Senior engineers respect engineers who learn from their estimates. Treat the slip as a calibration data point, not a failure.

---

### → Exec (corporate + bounded)

**EN:**
> "[Feature] will ship Tuesday instead of Friday. Scope unchanged. I'll share the new date with [stakeholders]. No customer impact from the delay."

**ZH：**
> "[功能] 改为下周二发布，原本周五。范围不变。会同步给 [相关方]。延期不影响用户。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** Execs need: new date, scope status, customer impact. In exactly that order. Anything else is noise.

---

### → Client (corporate + humble)

**EN:**
> "Update on [feature] delivery: we are on track for Tuesday [date], one day later than the original plan. Root cause identified, work continues, no risk to the rest of the roadmap."

**ZH：**
> "[功能] 交付进度更新：我们将按下周二 [日期] 发布，比原计划晚一天。原因已确定，工作进行中，不影响路线图其余部分。"

---

## Backup lines by style / 风格备选

### Deflective (only when it's actually upstream)

**EN:** *"We hit a blocker from [external dependency / vendor / upstream team] that added 2 days to the plan."* ← must have evidence.

**ZH：** *"[外部依赖/供应商/上游团队] 的问题给计划多加了两天。"* ← 必须有证据。

**Risk:** 🔥🔥🔥 if the "external" party is contacted and disagrees with the timeline.

---

### Philosophical (for thoughtful peers)

**EN:** *"The estimate was built on the optimistic branch of the search tree. The real work tree was deeper."*
**ZH：** *"我当时估的是乐观路径。实际树要深。"*

**Use:** For senior engineers over coffee, not exec emails.

---

### Corporate (for written status)

**EN:** *"Revised delivery target: [new date]. Scope preserved. Primary driver: [1 phrase]. No downstream impact identified."*
**ZH：** *"新交付时间：[新日期]。范围不变。主要原因：[一句话]。未发现下游影响。"*

---

## When they push back / 被追问应对

**They ask:** "Why didn't you tell me sooner?"

If true: own it.
> "I should have. I kept thinking I'd close it, and each day I convinced myself one more would do it. Telling you now instead of Monday."

> "确实，该早说。我一直在想多给自己一天就好，结果拖到今天。但还是提前跟你说了，不是等周一。"

**They ask:** "Is this going to happen again?"

> "Same class of miss? I'm going to pad DB-migration-type work by 30% going forward. For unknowns I haven't seen before, I'll flag risk in the estimate."

> "同类原因不会。今后涉及数据库迁移这种我加 30% buffer；碰到没做过的东西，在估时就标风险。"

**They ask:** "Can you just push harder?"

This is the trap question. Do not say yes.

> "I can push, but the remaining work has real dependencies (testing, review, sign-off) that don't compress well. Pushing saves maybe 4 hours out of the 2-day delta."

> "我可以赶，但剩下的工作里有测试、review、sign-off 这些挤压不了的。再怎么赶最多省 4 小时，两天的 delta 挤不出来。"

---

## Common slip framings and their risks

| Framing | Believability | Backfire | When to use |
|---|---|---|---|
| "Underestimated complexity" | ⭐⭐⭐⭐ | 🔥 | Always safe, default choice |
| "Unknown unknowns" | ⭐⭐⭐ | 🔥🔥 | Only if honestly surprising |
| "Scope creep" | ⭐⭐⭐⭐ | 🔥 if true / 🔥🔥🔥🔥 if not | Need receipts |
| "Waiting on others" | ⭐⭐⭐ | 🔥🔥🔥 | Dangerous — check with them first |
| "Tech debt surfaced" | ⭐⭐ | 🔥🔥🔥 | Only if the debt is documented |
| "Life happened" | ⭐⭐⭐⭐ | 🔥 | Humans are humans; use sparingly |

---

## Do NOT use / 禁用

- ❌ "Should be done soon" without a date
- ❌ Announcing slip *on* the deadline day at 4pm
- ❌ Blaming a colleague who's in the thread
- ❌ "Underestimated" used as a pattern more than 2 times in a quarter (pattern = calibration problem = real career issue)
- ❌ Silent missed deadline. Missing silently is 10x worse than missing loudly.

- ❌ "快好了" 且无具体日期
- ❌ deadline 当天下午四点才报延期
- ❌ 甩锅给群里还在的同事
- ❌ 一个季度内连续三次"估短了" —— 那是估能力问题，不是 bug
- ❌ 沉默过线。沉默延期比大声延期严重 10 倍。
