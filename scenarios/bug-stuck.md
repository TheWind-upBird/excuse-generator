# Scenario: Bug stuck / 修不动的 bug

**Situation:** You've been on a bug for more than your estimate. Someone is about to ask for an update. You don't have one.

**处境：** bug 搞了比预期久，马上有人要问进度，你还没有答案。

---

## Trigger phrases / 触发关键词

- "I've been stuck on this bug for X days"
- "can't figure out why [thing] is happening"
- "the bug is weirder than I thought"
- "修不动了"、"卡在这个 bug 上"、"查不出来"

---

## Recommended audience targeting

| Audience | What they actually want to hear |
|---|---|
| PM | A timeline, not a diagnosis |
| Tech Lead | What you've ruled out + next hypothesis |
| Exec | Binary: on track / not. If not, when |
| Reviewer (if bug is in their PR area) | Technical specifics |
| Self | Permission to step away for an hour |

---

## Primary lines by audience / 各对象推荐主线

### → PM (humble + bounded)

**EN:**
> "Bug's taking longer than I estimated — I'm narrowing it down but not there yet. I'll have either a fix or a clear blocker to tell you about by [specific time]."

**ZH：**
> "这个 bug 比我估的难，还在收敛，但没到能给完整答案的程度。[具体时间] 之前要么修好要么跟你说清楚卡在哪。"

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

---

### → Tech Lead (humble + technical)

**EN:**
> "Been in this for [N] hours. I've ruled out [X] and [Y]. My current hypothesis is [Z]. If I can't repro [Z] by [time], I'll escalate. Want to pair?"

**ZH：**
> "卡了 [N] 小时。X 和 Y 排除了，当前假设是 Z。Z 如果 [时间] 之前复现不了我就求援。要 pair 一下吗？"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** With tech leads, specificity is safety. Never say "some kind of" or "a weird thing" — pick a concrete hypothesis even if you're unsure.

---

### → Exec (corporate + humble)

**EN:**
> "One open issue blocking [feature]. Working on it. Will report in Friday's update either way."

**ZH：**
> "[功能] 还有一个未解决的问题，在处理中，周五 update 里给你结论。"

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** Execs don't want to know the bug. They want to know whether Friday is at risk.

---

### → Self (humble + philosophical)

**EN:**
> "This is a hard bug. The fact that I'm stuck doesn't mean I'm stupid. Step away for 30 minutes, come back with fresh eyes, and if I'm still nowhere by EOD, ask [senior engineer] tomorrow."

**ZH：**
> "这就是一个难 bug，卡住不代表我不行。先离开 30 分钟换个脑子，到下班如果还没进展，明天就找 [同事] 问。"

---

## Backup lines by style / 风格备选

### Deflective fuel (use if truly applicable)

**EN:** *"This looks like a known interaction between [lib] and [other lib] — there's an open issue upstream."* ← only use if you can link the issue.

**ZH：** *"这像是 [库 A] 和 [库 B] 的已知交互问题，上游有开着的 issue。"* ← 必须能贴出链接。

### Vague fuel (for Slack one-liner)

**EN:** *"Still chasing — will update you."*
**ZH：** *"还在追，有进展同步。"*

**Warning:** 🔥🔥🔥 if used more than once per day to the same person.

### Philosophical (for architecture-aware peers)

**EN:** *"It's at the intersection of [async] and [caching], which is usually where these things live."*
**ZH：** *"这个 bug 卡在异步和缓存的交界处，这一带本来就是高发区。"*

---

## When they push back / 被追问应对

**They ask:** "What *specifically* are you stuck on?"

Switch to `humble + technical`. The worst answer is more vagueness.

> "The repro is intermittent — I see it in prod logs but can't trigger it locally. I'm trying to narrow the trigger now."

> "复现是偶发的 —— 线上日志能看到，本地触发不了。在收敛触发条件。"

**They ask:** "Why didn't you ask for help earlier?"

Accept the fair point; don't defend.

> "Fair. I'll raise my hand sooner next time. For this one — going to ping [senior] in 30 min if I'm not through the repro."

> "说得对，下次我会早点喊。这个 —— 再 30 分钟没复现我就去找 [同事]。"

---

## Escalation ladder / 升级路径

1. Hour 1–2: silent work, no update needed
2. Hour 3–4: quick status (humble + specific)
3. Hour 5–6: escalate to tech lead, pair
4. End of day 1: honest timeline revision to PM
5. Day 2 morning: "if no progress by lunch, we're switching approach"
6. Day 2 afternoon: swap pairs or request senior help
7. Day 3: this is no longer just a bug. Stop pretending. Re-estimate feature, talk to PM about scope.

One day stuck = normal. Three days silently stuck = reputation damage.

一天卡住很正常。三天默默卡住是口碑减分。

---

## Do NOT use / 禁用

- ❌ "Race condition" without a sequence diagram (🔥🔥🔥 with tech leads)
- ❌ "Environment issue" without evidence from multiple environments
- ❌ Blaming the bug on whoever wrote the module unless you have specific cause
- ❌ Silence for more than a full workday
- ❌ "Almost done" — the most overused, least believed line in software

- ❌ 没有时序图的"并发问题"
- ❌ 没证据的"环境问题"
- ❌ 没具体线索的"这是前人写的锅"
- ❌ 超过一整个工作日的沉默
- ❌ "快好了" —— 软件行业被滥用最严重、可信度最低的一句话
