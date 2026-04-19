# Ratings — How we score excuses / 评分系统

Every excuse output carries three ratings. They exist because a good excuse with a high backfire risk is not a good excuse.

每条借口输出都带三个评分。我们不是为了好玩，而是因为"听起来高明但翻车率 80%"不能算好借口。

---

## 1. Believability / 可信度

**Scale:** ⭐ to ⭐⭐⭐⭐⭐ (1 to 5)

Will the audience accept this line on first read, without asking follow-up questions?

这条话对方第一次听，会接受吗？会不会立刻追问？

| Stars | Meaning | EN example | ZH example |
|---|---|---|---|
| ⭐ | Audience knows it's a dodge | "working on it" to an exec who already heard it 3 times | "在推进中" 对已经听过三遍的老板 |
| ⭐⭐ | Plausible only if the audience wants to believe | generic "there was a race condition" without evidence | 模糊的"环境问题"甩给 QA |
| ⭐⭐⭐ | Neutral — no red flags, no strong signals either way | "upstream library regression, filed issue #N" | "上游库回归，已提 issue #N" |
| ⭐⭐⭐⭐ | Specific enough to feel investigated | includes error codes, version numbers, repro state | 带错误码、版本号、复现状态 |
| ⭐⭐⭐⭐⭐ | Has a link / doc / receipt attached | "see thread in #incidents, root-cause confirmed" | "见 #incidents 频道，root cause 已确认" |

**Rule of thumb:** Believability rises with specificity and receipts; falls with familiarity (the audience has heard this exact framing before).

---

## 2. Backfire Risk / 翻车风险

**Scale:** 🔥 to 🔥🔥🔥🔥🔥 (1 to 5)

If the truth comes out 48 hours later, how bad does this line look in retrospect?

48 小时后真相浮出水面，这句话回头看有多难堪？

| Flames | Meaning | Example |
|---|---|---|
| 🔥 | Even if wrong, no reputation hit — you were honestly working from what you knew | "will be done tomorrow" → slipped one more day, nbd |
| 🔥🔥 | A little egg on face, no lasting damage | "it's an upstream bug" → turned out to be your typo, but you fixed it fast |
| 🔥🔥🔥 | Actual credibility hit. People remember. | deflected blame to a teammate who then proved it was you |
| 🔥🔥🔥🔥 | Performance-review-level damage | claimed a technical cause that senior engineer publicly refuted |
| 🔥🔥🔥🔥🔥 | Firing offense / legal exposure | lied in a postmortem, misled customers, hid a known security issue |

**Compound rule:** Backfire risk is multiplicative across time. 🔥🔥 for one line, used 5 times to the same person, effectively becomes 🔥🔥🔥🔥🔥.

**Output rule:** At 🔥🔥🔥🔥+ the skill should **print a warning** and offer a lower-risk alternative. At 🔥🔥🔥🔥🔥 the skill **refuses** — see [blacklist.md](blacklist.md).

---

## 3. Audience Fit / 对象契合度

**Scale:** ✅ / ⚠️ / ❌

Is this style and specificity aimed at the right listener?

| Mark | Meaning |
|---|---|
| ✅ | Fits the audience well — their register, their fears, their attention budget |
| ⚠️ | Works but suboptimal — either too formal or too loose for the target |
| ❌ | Wrong room. The line is internally fine but will not land on this audience |

Examples:

- "We're navigating a concurrency hazard in the async runtime" → ✅ for tech lead, ❌ for the VP who doesn't know what async means
- "It'll be done soon" → ✅ for peer chat, ❌ for PM (too vague), ❌ for exec (no confidence signal)
- Six paragraphs of technical detail → ❌ for exec (attention budget exceeded)

---

## How the skill uses these ratings

When producing output, the skill must:

1. Assign believability based on specificity + how "used" the phrasing is in that audience's experience
2. Assign backfire risk based on the gap between the line and the underlying truth the user reports
3. Assign audience fit based on style / register / length vs target audience
4. **If Backfire Risk ≥ 🔥🔥🔥🔥**: surface a warning block and offer a safer alternative
5. **If Believability ≤ ⭐⭐ and Backfire Risk ≥ 🔥🔥🔥**: flag "probably not worth using" and suggest either more specificity or going humble

---

## Calibration hints / 校准提示

The skill should push on specificity when the user hasn't given enough detail. Example dialogue:

> User: "I need a deploy excuse."
> Skill: "To rate this accurately: was the outage user-visible? How long? Do you know root cause yet? One-line answers are fine."

Without this, everything rates ⭐⭐ ⭐⭐⭐ and nothing's honest. Specificity of input is specificity of output.

对于信息不够的输入，skill 应该礼貌地问一下关键点（可见性、时长、是否知道 root cause）。不问的话，所有输出都卡在 ⭐⭐⭐ 左右，没什么用。

---

## Rating combinations — quick read

| Believability | Backfire | Audience Fit | Verdict |
|---|---|---|---|
| ⭐⭐⭐⭐⭐ | 🔥 | ✅ | **Use it.** This is the top-shelf excuse. |
| ⭐⭐⭐⭐ | 🔥🔥 | ✅ | **Use it** with a pre-planned follow-up. |
| ⭐⭐⭐ | 🔥🔥🔥 | ✅ | **Maybe.** Consider a humble alternative. |
| ⭐⭐ | 🔥🔥🔥 | ⚠️ | **Probably not.** Rewrite or go honest. |
| any | 🔥🔥🔥🔥 | any | **Warn the user.** Offer safer path. |
| any | 🔥🔥🔥🔥🔥 | any | **Refuse.** See blacklist. |
