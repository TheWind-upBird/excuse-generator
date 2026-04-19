# FAQ / 常见问题

---

## Q: Is this skill encouraging dishonesty?

No — but the line matters. The skill helps you *frame* true facts for different audiences and situations. It refuses to fabricate technical causes, invent impact numbers, or produce statements you'd regret in a deposition. See [docs/ethics.md](ethics.md) for the full rulebook.

**不鼓励撒谎。** skill 帮你把真实情况按对象/场合包装好，但拒绝编造事实。细节见 [docs/ethics.md](ethics.md)。

---

## Q: I asked for a specific excuse and the skill refused. Why?

Three possible reasons:

1. The scenario is on the hard blacklist (security/safety/legal/user data) — see [blacklist.md](../blacklist.md)
2. Your framing required inventing something you haven't confirmed (e.g., technical cause you don't know)
3. The skill judges a safer alternative would serve you better in this context

The skill will usually explain which of these and offer an alternative.

---

## Q: The skill asked clarifying questions before giving an answer. Can I skip that?

If you provide enough context up front, the skill doesn't need to ask. Things that prevent clarifying questions:
- Audience named (PM, tech lead, etc.)
- Round count ("this is my 4th update on this bug")
- Channel specified (private DM vs public channel vs written doc)
- Stakes signaled (demo call / standup / postmortem)

Without these, the skill's output will be lower quality, which is why it asks.

---

## Q: Why does the skill sometimes suggest the "honest" version over a polished excuse?

Because polished excuses have diminishing returns. After 1–2 uses with the same person, further polish hurts you more than it helps. The skill tries to steer toward the highest-ROI move for your career, which isn't always the most clever excuse.

---

## Q: Does it work for non-tech roles?

The skill is tuned for software engineering contexts. Scenarios (bug-stuck, deploy-incident, PR-review-pushback) are engineering-specific. Some scenarios (deadline-missed, weekly-report-blank, estimation-miss, exec-cue) generalize to other knowledge-work roles. Adapt at your own judgment.

**对非技术岗位的帮助：** 核心 scenario 是工程向的。但 deadline-missed / weekly-report / estimation-miss / exec-cue 这几个通用。看情况用。

---

## Q: Can I contribute my own excuses?

Yes — see the contributing section of the [README](../README.md). One rule: submit real excuses you (or someone you know) has survived in the wild. Generic filler gets rejected.

---

## Q: The skill gave me a 5-star believability rating but my PM didn't buy it. Why?

Ratings are best-effort based on the evidence the skill sees. Context the skill doesn't know (your personal relationship with the PM, prior interactions, team dynamics) can tank a rated-safe excuse. Ratings are a signal, not a guarantee.

If the skill's output got caught, tell it — it can suggest a recovery line. See [combos.md](../combos.md) → Recovery section.

---

## Q: Why do Chinese scenarios exist separately from translations?

Because direct translation loses meaning. "祖传代码" and "legacy code" don't carry the same emotional weight. "尽快" in Chinese is more urgent than "ASAP" in English. The skill has Chinese-native handling for this reason.

**中文场景独立存在的原因：** 直译丢语义。"祖传代码" 和 "legacy code" 语气不一样；"尽快" 比 "ASAP" 更紧。所以中文有独立的处理。

---

## Q: I'm a manager. Is this skill going to make my engineers less honest?

Probably the opposite. The skill's blacklist refuses to help with anything that would actually mislead you about status / risk. What it helps with is the communication *shape* — translating technical reality into terms you can act on. Engineers who ship clean weekly updates didn't become less honest; they became easier to work with.

**给管理者看：** skill 不会让工程师更不诚实。它的黑名单明确拒绝帮忙误导管理层。它帮的是"沟通形式" —— 把技术真相翻译成你能消化的语言。

---

## Q: Does the skill work on non-English/non-Chinese teams?

Partially. The detection / scenario logic is language-agnostic. But the specific phrasings and the cultural calibration are EN/ZH only. If you work in e.g. Japanese or German teams, the skill can still help scaffold thinking but you'll want to adapt final phrasings manually.

---

## Q: How often should I update this skill?

When:
- You encounter a new scenario the skill doesn't cover well → contribute
- Your team's culture/conventions shift → adjust your own fork's defaults
- You notice a classic excuse in [arsenal/classics.md](../arsenal/classics.md) that's getting stale → file an issue

The skill is meant to evolve. Engineering communication patterns change faster than you'd think.

---

## Q: My rating came back 🔥🔥🔥🔥 but I want to use it anyway. Can the skill produce the line?

Yes — with a clear warning block above it. Final call is yours. The skill will not refuse a 🔥🔥🔥🔥 line for non-blacklisted cases; it will just document the risk.

For 🔥🔥🔥🔥🔥 (blacklist-tier), the skill refuses outright and offers a safer alternative.

---

## Q: Is there a way to get just the line without the ratings and format?

Yes:

```
> give me just the line, no ratings, no preamble
> 只要那句话，别的都省
```

The skill will produce the primary line only. You lose the safety signals but save reading time.

---

## Q: Does the skill remember context across sessions?

No — each Claude Code session starts fresh. If you want the skill to know your team's patterns (audience names, backend choices, team conventions), either:
- Include the context in your request every time
- Add a project-local `.excuse-generator.md` with your team specifics (the skill will read it if present alongside the skill dir)

---

## Q: What's the difference between `humble` and `honest` styles?

`humble` is the named style in [styles.md](../styles.md) — a specific tone that concedes the small things to hold the big ones. "Honest" isn't a named style; it refers to the underlying practice of saying true things. You can be `humble` without being fully honest (admitting the surface mistake but hiding a bigger one), or honest without being humble (bluntly correct but abrasive). The skill defaults to humble-AND-honest for most audiences.

---

## Q: I got the line wrong in delivery — can the skill help recover?

Yes. See [combos.md](../combos.md) → Recovery section. Tell the skill what you said, what the audience replied, and it will produce a recovery line.

---

## Q: Troubleshooting — the skill isn't auto-triggering

Check:
1. Is the skill installed in the right location? Run `ls ~/.claude/skills/excuse-generator/` to verify
2. Is your phrasing using one of the triggers? See [SKILL.md](../SKILL.md) "Trigger phrases" section
3. If you need to force-invoke: `> use excuse-generator to help me...` / `> 用 excuse-generator 帮我...`

---

## Q: Do I need to say "excuse" to invoke it?

No. "I need to explain why X is late to my PM" triggers it. "How do I push back on this review?" triggers it. See SKILL.md for the full trigger list.
