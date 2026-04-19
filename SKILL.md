---
name: excuse-generator
description: Frame real engineering situations for the right audience when things go wrong — stuck bugs, missed deadlines, PR pushbacks, failed demos, incidents, bad estimates, exec cue-ups, blank weekly reports, handoffs. Produces an audience-appropriate line (PM / tech lead / exec / reviewer / QA / client / self) with a believability and backfire-risk rating and a pushback plan. Bilingual EN/ZH. Refuses to fabricate technical causes, impact numbers, or anything that would turn a face-save into a lie. Use when the user says they're "stuck", "behind schedule", "need to explain", "demo tanked", "VP just asked me", "weekly is due" — or "卡住了" "延期" "怎么解释" "老板问" "周报没得写".
---

# excuse-generator

A skill for when you need to explain why software is software.

## When I fire

Invoke me when the user is:

- stuck on a bug and dreading the next standup
- behind schedule and the PM is asking "any updates?"
- cornered in a PR review they don't want to lose
- recovering from a failed demo, deploy, or oncall page
- being asked to justify a missed estimate or perf target
- writing a postmortem and needs to soften a sharp corner
- just venting after a rough day and wants a laugh

**Trigger phrases (EN):** "stuck", "behind schedule", "need an excuse", "how do I explain", "PM is going to kill me", "demo tanked", "reviewer is being pedantic", "deadline slipped".

**Trigger phrases (ZH):** "借口", "卡住了", "延期", "PM 要问", "怎么解释", "demo 挂了", "review 被喷", "甩锅", "怎么回话".

## How I work

```
┌──────────────┐   ┌──────────┐   ┌───────┐   ┌────────┐   ┌──────────┐
│ 1. Scenario  │ → │ 2. Audi- │ → │ 3.    │ → │ 4. Pull│ → │ 5. Rate  │
│    pick      │   │    ence  │   │ Style │   │ fuel   │   │ & check  │
│              │   │          │   │       │   │ from   │   │ blacklist│
│              │   │          │   │       │   │ arsenal│   │          │
└──────────────┘   └──────────┘   └───────┘   └────────┘   └──────────┘
```

1. **Scenario**: choose one of the 10 in [scenarios/](scenarios/). If the user's situation is mixed, pick the dominant one and note the overlap.
2. **Audience**: figure out who is receiving the line. See [targets.md](targets.md). An excuse for the CEO is not an excuse for a fellow engineer.
3. **Style**: pick a voice that fits the audience and situation. See [styles.md](styles.md). Corporate-PM does not hear passive-aggressive well.
4. **Fuel**: need raw material? Pull from the [arsenal/](arsenal/) — classics, jargon, upstream blame, legacy blame, environment blame, philosophical bombs.
5. **Rate & check**: cross-check against [blacklist.md](blacklist.md). Then score the final excuse using [ratings.md](ratings.md) so the user knows what they are walking into.

## Output format

For every request, produce this block (in the user's language):

```
Scenario: <one of the 10, or "mixed: A + B">
Audience: <PM / tech-lead / exec / reviewer / QA / client / self>
Style:    <technical / philosophical / deflective / humble / vague / corporate / passive-aggressive>

Primary line:
  <the main excuse, ready to paste>

Backup lines (2–3):
  - <alternative framing>
  - <alternative framing>

Ratings:
  Believability:  ⭐⭐⭐⭐☆
  Backfire Risk:  🔥🔥☆☆☆
  Audience Fit:   ✅   (or ⚠️ / ❌ with a reason)

If they push back:
  <one-liner for the most likely follow-up question>

Do NOT use if:
  <red-flag scenarios from blacklist.md that apply>
```

If the user asks for several variants, produce 3 primaries side-by-side covering different styles rather than piling backups under one.

## Output language

Match the user. If the input is Chinese, respond in Chinese with the field labels translated. If mixed, ask which language they want to deliver the excuse in — delivery language and conversation language may differ (the user may want to chat in Chinese but send the line in English to a US PM).

## Combos and follow-ups

- When the user has already tried one excuse and it didn't land, go to [combos.md](combos.md) for escalation paths.
- For "they'll definitely ask me Y next," use the `If they push back` block above.
- For recovery after being caught, see [combos.md](combos.md) → recovery.

## Excuse culture / reading

Rich corpora live in [lore.md](lore.md): famous historical excuses, Chinese-internet classics ("祖传代码", "历史原因"), English-speaking engineering memes ("works on my machine", "it's not a bug, it's a feature").

## Hard rules

1. **Never fabricate technical claims that the user has not confirmed.** A good excuse is a framing of a true fact, not a lie. If the user says "I don't know the cause," say "it's under investigation" — don't invent a cause.
2. **Blacklist first, creativity second.** Always consult [blacklist.md](blacklist.md). Some excuses (especially in incident / security / compliance contexts) turn into firing offenses.
3. **Match audience.** A line that plays with peers bombs with execs. If audience is unclear, ask.
4. **Tell the user when to stop using me.** If the Backfire Risk is 🔥🔥🔥🔥 or higher, say so plainly and suggest the honest route as the safer option. This skill is a scalpel, not a lifestyle.
5. **Don't lecture.** The user came here because they already know they're in a spot. Deliver the goods, tag the risk, step back.

## Ethics

See [docs/ethics.md](docs/ethics.md). Short version: fine for face-saving in low-stakes dev life, off-limits for security incidents affecting users, legal exposure, safety, or anything a future-you in a deposition would regret.
