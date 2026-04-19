# Combos — Escalation, Recovery, Multi-turn / 组合技

A single excuse is a punch. A combo is a conversation. This file covers:

1. **Starters** — the opening line that sets up follow-up room
2. **Escalation** — what to say when the first excuse didn't land
3. **Recovery** — what to say when the excuse got caught out

单条借口是一拳。组合技是一场对话。本文讲：
1. **开局** —— 留有余地的开场白
2. **升级路径** —— 第一条没奏效怎么加码
3. **抢救** —— 被戳穿之后怎么止损

---

## 1. Starters — 留好退路的开场 / Opening moves

A good starter gives you a second move.

好的开场给你第二步。

### Starter A: The Bounded Delay / 有边界的延期

> "Heads up — [thing] is taking longer than I estimated. I'll know by [specific time] whether I can still hit Friday or need another 2 days. Will update you either way."

> "先提前说一下 —— [事情] 比我预估得久。[具体时间] 之前我能判断能不能赶上周五，不能的话大概再要两天。无论哪种都会同步你。"

**Why it works:** You've admitted slippage (honest), bounded the uncertainty (gives listener control), and committed to a follow-up (prevents silent-slip blame).
**Follow-up room:** If you later need more time, you've already primed for it with "or another 2 days."
**Escalates to:** Any of the 10 scenarios if the delay deepens.

### Starter B: The Investigation Is Live / 正在排查

> "Quick status: not fixed yet. I've ruled out A, B, C. Next two hypotheses are D and E — testing D now. If D fails I'll escalate."

> "进度同步：还没修好。A/B/C 已排除。下两个假设是 D 和 E，正在测 D。D 不中就求援。"

**Why it works:** Shows you're not stuck in circles. Pre-commits to escalation, which is the thing the listener actually wants to know will happen.
**Escalates to:** `scenarios/bug-stuck.md` line if D and E both fail.

### Starter C: Scope Reframing / 重新定义边界

> "Before I give an ETA — I realized the scope is wider than the ticket said. [Specific extra thing]. Want to talk about whether we want the full fix or a minimal patch first?"

> "在给 ETA 之前 —— 我发现这事的范围比 ticket 里写的宽。具体是 [xx]。要不要先聊一下：是做完整修复还是先做个 minimal patch？"

**Why it works:** Converts "you're late" into "we have a product decision to make." Buys you time inside a different conversation.
**Risk:** Only works if the scope really is wider. Faking this is caught in one round.

---

## 2. Escalation paths — 没奏效怎么加码 / When the first line didn't land

You said something. They pushed back or went quiet. Now what?

### 2.1 If you said `vague` and they asked specifically

**Situation:** "still investigating" → they asked "investigating what exactly?"

**Do not double down on vague.** It was a one-shot style. Switch to `humble` with whatever specific is actually true.

> "Fair question. I've narrowed it to the retry path but haven't reproduced the exact trigger. Will have either a repro or a working theory by [time]."

> "这个问题问得对。问题缩到了重试那段，但具体触发条件没复现到。[时间]之前要么给你复现步骤要么给你一个 working theory。"

---

### 2.2 If you said `deflective` and the deflect was challenged

**Situation:** "upstream library bug" → they said "which version? which issue?"

**If you can source it**, produce the receipt immediately. 👍
**If you can't**, fold fast:

> "You know what — let me verify that. I was going off the error stack trace, haven't opened an upstream issue. I'll check and come back to you in an hour."

> "你这问对了 —— 我再确认一下。我是看 stack trace 判断的，还没去上游提 issue。一小时内给你准信。"

**Why:** Pretending to have a source you don't is the fastest way to lose long-term trust. Graceful retreat preserves it.

---

### 2.3 If you said `technical` and they asked a follow-up you can't answer

**Situation:** You name-dropped "head-of-line blocking under HTTP/2 multiplexing" and they asked "so what are the actual pool settings?"

**Immediate pivot to `humble`:**

> "Honestly I threw out a hypothesis that fits the symptoms but I haven't measured it. Let me go check the actual config and get back to you with numbers."

> "说实话我是看症状做的假设，还没测过。我去看一下实际的 pool 配置，带数据再给你回。"

**Why:** Jargon gets you caught fastest. The only recovery is fast admission.

---

### 2.4 If you said `humble` and they want more / doubled down

**Situation:** "I underestimated this one" → they said "so what went wrong in your estimate?"

This is actually a friendly follow-up. Answer specifically:

> "The DB migration path looked like a one-liner; I missed that the columns had a collation mismatch that only shows up on rows older than 2022. Rare but we have them."

> "迁移路径看起来是一行 SQL，我没看到 2022 年以前的行有 collation 不一致，量不大但确实有。"

**Why:** Specific causes of estimation error are what managers actually want. This is the *good* conversation to be in. Don't retreat from it.

---

### 2.5 If you said `corporate` and got called out for vagueness

**Situation:** "We identified a deviation from projected performance" → "What does that mean in English?"

**Immediate translation:**

> "The latency is 40% above target for the top 1% of requests. Cause is the new retry logic amplifying slow downstream calls. Fix is reverting the retry change for now while we build a smarter version."

> "P99 延迟比目标高 40%。原因是新的重试逻辑把下游的慢调用放大了。先把重试改动回滚掉，同时做一个更聪明的版本。"

**Why:** Corporate register is for listeners who prefer it. If they prefer plain English, give them plain English immediately. Don't double down.

---

## 3. Recovery — 被戳穿后 / After the excuse was caught out

This is the hardest moment. The listener knows the excuse doesn't hold. Your job now is to preserve trust going forward, not win the current exchange.

被戳穿是最难的时刻。对方知道你的借口立不住。你现在的目标是保住之后的信任，不是赢掉这一轮。

### The Universal Recovery / 万能抢救 — single most important line in this file

> "You're right, I over-claimed. Actual situation is [X]. I'll have [concrete thing] by [concrete time]."

> "你说得对，我刚才说得有点过头。实际情况是 [X]。[具体时间] 之前给你 [具体东西]。"

**Three moves in one line:**
1. Admit explicitly — no weasel words
2. Replace with truth
3. Commit to a concrete next step

**Why:** Long-term trust erosion happens when people catch you in a minor thing and you try to wriggle. Short-term cost of admitting clears the slate.

---

### What NOT to do after getting caught

- ❌ Double down on the original story
- ❌ Produce a second, bigger excuse ("well actually the real reason is...")
- ❌ Get emotional ("I'm doing my best here")
- ❌ Go silent (reads as sulking)
- ❌ Blame the person who caught you

- ❌ 硬扛原版故事
- ❌ 立刻抛出更大的借口（"其实真正的原因是..."）
- ❌ 情绪化 ("我已经很努力了")
- ❌ 消失不回
- ❌ 反咬一口

---

### Recovery in written form / 书面道歉版

For written channels (Slack, email, PR comments) where you were caught:

> "Correction on what I said earlier — [specific correction]. Sorry for the noise. Current status is [X]."

> "纠正一下之前说的 —— [具体更正]。抱歉造成误导。当前状况是 [X]。"

**Why:** A short written correction goes on the record as "this engineer corrects themselves." That's actually a plus in long-term reputation. Silent retraction or hoping people forget is the plus that becomes a minus.

---

## 4. Multi-turn example / 多轮完整示例

### Scenario: bug stuck, PM asked on Mon, Tue, Wed

**Mon (first ask):** `humble + bounded`

> "Running into a nastier corner case than expected. Should know by EOD tomorrow if I can still hit Friday."

> "遇到了一个比预期烦的边界 case。明天下班前我能判断能不能赶上周五。"

**Tue (still stuck):** `humble + specific`

> "Update: narrowed it to the async retry path. I think it's race-on-cancellation but haven't repro'd cleanly. If I don't have a repro by noon tomorrow I'll pair with [senior]."

> "更新：问题缩到了异步重试那段。猜是取消时的竞态，但还没干净复现出来。明天中午前还没复现就拉 [同事] pair。"

**Wed (noon, still stuck):** `humble + escalate`

> "Didn't crack it. Paired with [senior] just now — we have a clearer hypothesis. Revised ETA: Tuesday next week. Not Friday. Sorry for the slide."

> "没拿下。刚刚和 [同事] pair 过了，有了更清晰的假设。新 ETA：下周二。不是周五了。抱歉延期。"

**Notes on the sequence:**
- No style flip-flop. All humble. Signals consistency.
- Each update has a concrete commitment for the next step.
- The Wed slip-announcement is softened by two days of prior "it might slip" priming.
- `passive-aggressive` at any step here would poison the rest of the conversation.

This is the core pattern: **plant the slip in advance, report specifics along the way, announce the actual slip with a revised date, never go silent.**

核心模式：**提前埋延期可能性、途中用细节更新、实际延期时给新日期、全程不消失。**
