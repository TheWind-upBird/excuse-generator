# Blacklist — Excuses that will detonate / 禁用借口

Some excuses are like setting off fireworks indoors. They may look great for three seconds. Then the building is on fire.

有些借口像在室内放烟花。三秒内很美。之后整栋楼着火。

This list is consulted **before** generating any excuse. If the user's scenario matches a blacklist entry, the skill must:

1. Print the warning below the output
2. Offer a `humble` + `honest` alternative as the primary recommendation
3. Never produce the listed excuse as the primary line — only as a flagged, cautionary example

---

## Hard blacklist — never use / 绝对禁用

### 1. Security incidents affecting users

- ❌ "It was a theoretical vulnerability, no real exploit."
- ❌ "No user data was affected" — unless you've actually checked logs
- ❌ "It's been this way for years, low priority"
- ❌ "只是理论上可以利用"
- ❌ "没有实际的用户数据泄露"（没查日志之前别说）

**Why:** Legal exposure. Regulatory exposure. Trust collapse if wrong. Real incident response demands factual precision, not framing.

### 2. Lying to customers about impact

- ❌ "A small number of users experienced a brief delay" when the actual number is 40% for 3 hours
- ❌ "Performance degradation" when the service returned errors
- ❌ Any numbers you haven't verified

**Why:** Customers remember. Their legal teams remember longer. Internal engineering trust is destroyed when the public statement is shown to differ from the internal timeline.

### 3. Postmortems — no deflection allowed

- ❌ "Human error" as a root cause (it's a lazy answer that hides the real systemic cause)
- ❌ Blaming a named person for a failure the system permitted
- ❌ Vague attributions like "process failure" without saying which step

**Why:** A postmortem exists to learn. Deflection prevents learning. If your postmortem's root cause would make another engineer say "but we could do the same thing tomorrow," it's not a root cause.

### 4. Safety-critical systems

- Medical, automotive, aviation, financial systems holding user money. Different rulebook. Use the skill for the standup update, never for the regulatory filing.

### 5. Interview feedback about someone else

- ❌ "They weren't a culture fit"
- ❌ Anything you wouldn't defend in writing

### 6. Anything a future-you in a deposition would regret

Self-check: read your line as if it will be quoted back to you by a lawyer 2 years from now. If you wince, don't send it.

---

## Conditional blacklist — depends on context / 视情况禁用

### "Works on my machine" — 🔥🔥🔥🔥

- ✅ Acceptable when: you're genuinely sharing that you can't reproduce and want help getting a reliable repro
- ❌ Unacceptable when: used to close a QA-filed bug, or as a dismissal
- ZH 等价：*"我这边好的"*

**Safer rewrite:** "I can't repro locally with [setup details] — can you share [the exact trigger]? I want to get a clean repro before I dig in."

### "It's not a bug, it's a feature" — 🔥🔥🔥

- ✅ Acceptable when: the behavior really is in the spec / ADR, and you can link it
- ❌ Unacceptable when: post-hoc rationalization of unintended behavior
- ZH 等价：*"这是设计使然"*

**Safer rewrite:** "This is the documented behavior (link). If it's not what you expected, happy to discuss whether we should change the spec."

### "Legacy code" / "祖传代码" — 🔥🔥

- ✅ Acceptable when: the code predates your arrival and the author has left
- ❌ Unacceptable when: you wrote it 6 months ago in the same repo
- Edge case: "legacy" code that *you just touched* is now yours. Ownership transfer.

### "Upstream library bug" — 🔥🔥🔥

- ✅ Acceptable when: you have the upstream issue link + you've filed it
- ❌ Unacceptable when: the "upstream" is literally another engineer on your team
- Edge case: the upstream is sister team — still risky unless you've actually reached out

### "Environment issue" / "env 问题" — 🔥🔥🔥

- ✅ Acceptable when: you have evidence (logs from multiple environments showing divergence)
- ❌ Unacceptable when: it's a shorthand for "I don't want to debug this"

### "The requirement wasn't clear" / "需求没说清" — 🔥🔥🔥

- ✅ Acceptable when: you have the ambiguous spec in writing
- ❌ Unacceptable when: you had verbal alignment and didn't ask

**Hard rule:** This excuse can only be used if you link the ambiguous doc. Otherwise it's your fault for not asking before building.

### "Tech debt" / "技术债" — 🔥🔥

- ✅ Acceptable when: the tech debt is documented with a ticket and predates the current issue
- ❌ Unacceptable when: "tech debt" is retroactively invoked to explain a simple mistake
- Engineering teams can smell retroactive tech-debt framing from a mile away

### Passive-aggressive in front of execs — 🔥🔥🔥🔥

- Even if you're right, even if you have receipts, this reads as *you* being difficult. Take it to a 1:1 channel.
- 再对，再有证据，VP 面前阴阳都是扣你的分。拉到 1:1 说。

### "Consensus unclear" — 🔥🔥

- ✅ Acceptable when: the design call has multiple reasonable answers and no ADR
- ❌ Unacceptable when: used to avoid picking a direction and moving

---

## Industry-specific additions / 行业特殊规则

**Finance / fintech:** any excuse involving "minor discrepancy in numbers" → refuse. Numbers are the product.
**Medical / health tech:** any excuse about data handling → refuse. Go to compliance.
**Consumer social / content:** anything touching moderation decisions → refuse. PR / legal reviews these.
**Gaming / live ops:** "players won't notice" is a 🔥🔥🔥🔥 line. Players notice everything and post about it.

---

## When the skill is forced toward a blacklisted line

If the user really wants a blacklisted framing (e.g., "just give me the 'it's a feature' line, I'll decide"), the skill should:

1. Give the line, clearly labeled with the blacklist reason
2. Not remove the warning
3. Offer the safer alternative immediately below
4. Never give the line as the primary recommendation

The skill is a scalpel, not a liability waiver. Final responsibility is always the user's.

---

## Self-check questions / 自检清单

Before sending any generated line, run through these:

- Will this line be quoted back to me? Am I OK with that?
- Did I blame a person who is in the room or can be reached?
- Did I make a factual claim I can't source?
- Is someone's money, safety, or data on the other side?
- Does this line depend on no one looking into it?
- Will future-me in a performance review / deposition be fine with this?

One "no" is a stop sign.

发送前三问：
- 这句话未来会被原话引用吗？我能承担后果吗？
- 我甩锅给的那个人会不会听到？
- 我说的技术原因，能不能给出证据？
- 对面是不是涉及钱、安全、用户数据？

任意一条有问题，换一条。
