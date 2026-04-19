# Lore — Culture and cross-language / 借口文化与中英对照

The excuses engineers have been repeating for decades, their current status, and where EN and ZH diverge.

---

## Hall of fame — 10 every engineer has heard

| Classic | Origin | Current status | ZH equivalent |
|---|---|---|---|
| **Works on my machine** | 1990s T-shirt canon | Partially retired by Docker; still lives cross-platform. Only use with self-aware irony. | 我这边好的 / 本地跑得挺好 |
| **It's not a bug, it's a feature** | 1985 Microsoft memo | Near-100% ironic now. Sincere exec use = career-limiting. | 这是设计使然 / by design |
| **Have you tried turning it off and on again?** | *The IT Crowd* (2006), older in reality | Annoyingly, often correct. Sincere with users, ironic with peers. | 重启试试 |
| **Legacy code** | Early-2000s enterprise Java | Universal shield. ZH 祖传代码 carries a reverent-resigned flavor EN lacks. | 祖传代码 |
| **Works as intended / Cannot reproduce / WontFix** | Bug-tracker dropdowns | Carry institutional weight; overused in Slack reads dismissive. | 按设计运行 / 无法复现 / 不修了 |
| **Race condition** | Real term, repurposed | Unfalsifiable to most audiences — which is why it's overused. Senior will ask for the interleaving. | 并发问题 / 时序问题 |
| **Rounding error** | From accounting | Covers float sins, off-by-ones, metric gaps. Works once per audience. | 精度问题 |
| **Spec was ambiguous** | Since specs exist | Often true, almost always your fault for not asking. Unusable without the quoted passage. | 需求没说清 |
| **We'll address this in a follow-up PR** | GitHub/GitLab era | Defers infinitely by default. Reviewers track these. | 下一个 PR 处理 |
| **Flaky test** | CI era | 30% genuinely flaky, 70% bugs the author didn't want to debug. | 测试不稳定 |

---

## Chinese-internet specials

Phrases with no clean English equivalent, or where the Chinese version carries weight the English translation loses.

| Term | Literal | Feel | English closest |
|---|---|---|---|
| 历史原因 | historical reasons | Universally accepted; nobody asks *which* reasons | legacy/historical — weaker in EN |
| 祖传代码 | ancestral code | Reverent-resigned; a shrine you can't throw out | "Nobody touches that. It just works." |
| 上古代码 | ancient code | Pre-repo-history; escalation of 祖传 | — |
| 这是个产品决策 | it's a product call | Punts to PM in one line | "That's a product call, not engineering." |
| 向下兼容 | backward compatible | Deployed defensively to block *any* change, often without a real dependency | Weaker in EN |
| 对齐 | align | Magical meeting-culture delay; "还没对齐" buys infinite time | "Still aligning with stakeholders" — less potent |

## English-world specials

| Term | Meaning |
|---|---|
| **Spike** (noun) | "I'll poke at it for a few days." ZH 调研 is closest but more formal. |
| **Tech debt** | Debt metaphor is culturally central; ZH 技术债 exists but is a loan-word. |
| **"Outside our SLO"** | Late-2010s Google-import: "within error budget, leave it alone." |
| **Circle back** / **Ping me Monday** | Sales-culture deferrals inherited by eng managers; universally disliked. |

---

## Aged-badly excuses

Using these now marks you as out-of-date:

- "It's hard to test async code" (frameworks handle it now)
- "Mobile is a different beast" (true in 2012, not now)
- "We don't have time for tests" (🔥🔥🔥🔥 for a decade)
- "It's just prototype code" (if it's in main, it's not prototype)
- "向下兼容不能改" without naming a real dependency (managers now know this game)

---

## Cross-cultural warnings for mixed EN/ZH teams

- EN *"this is by design"* → direct to ZH is abrupt; soften with *"it's actually intended behavior — here's why."*
- ZH *"你说得对"* is stronger than EN *"fair point"* — use *"Yeah, you're right — good catch."*
- EN *"no worries"* is a pleasantry; ZH *"没事"* is a genuine waiver. Don't assume equivalence when admitting a mistake.

---

## Famous historical excuses in computing

Studied as *what not to do*:

- **Ariane 5 (1996)** — "reused code" survived a scaling change it wasn't designed for. Lesson: reuse implies assumptions hold in the new context.
- **Therac-25 (1985–87)** — blaming users ("inputting too fast") for a race condition that killed patients. Never blame the user in a safety-critical domain.
- **Knight Capital (2012)** — $440M in 45 min; "deployment issue" as the excuse when deployment discipline is the job. 🔥🔥🔥🔥 when deployment discipline is part of your role.

These are the case studies behind the blacklist in [blacklist.md](blacklist.md).
