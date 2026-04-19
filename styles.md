# Styles — 7 Voices / 七种说话风格

Pick the voice that fits the room. A line that lands with peers dies in front of a VP. A technical pedant loves jargon; a PM hears it as "this engineer is hiding something."

一条借口说出去效果，七分看风格。同级同事吃这套，VP 听来就是"这工程师有什么事瞒着我"。

---

## 1. `technical` — 堆术语派 / The Jargon Wall

**How it sounds:** You wrap a simple problem in three acronyms and two framework names. The listener nods because nodding is cheaper than admitting confusion.

**听起来像：** 用三个缩写加两个框架名把一个简单问题裹起来，对方点头，因为点头比承认听不懂容易。

**Examples:**
- EN: *"We're hitting a tail-latency spike in the downstream gRPC pool — looks like head-of-line blocking under HTTP/2 multiplexing when the CDN keeps connections warm past the idle threshold."*
- ZH：*"下游 gRPC 连接池的 P99 抖动，HTTP/2 多路复用在 CDN keep-alive 超过 idle threshold 时出现 head-of-line blocking。"*

**Works on:** Tech leads who want to look busy, PMs who don't want to seem ignorant, engineers one level below you.
**Bombs on:** Tech leads smarter than you (they'll ask follow-ups), security/compliance auditors, anyone who's seen this trick before.
**Believability ceiling:** ⭐⭐⭐⭐ (with real terms) / ⭐⭐ (with fake ones — and fake ones get you caught fast).
**Backfire risk:** 🔥🔥🔥 if caught. Lying with vocabulary is how juniors get known as liars.

**Hard rule:** Only use terms you could defend in a 5-minute follow-up. See [arsenal/technical-jargon.md](arsenal/technical-jargon.md).

---

## 2. `philosophical` — 哲学派 / The Great Tradeoff

**How it sounds:** You reframe the problem as an inherent tension in distributed systems / type systems / the human condition. The bug becomes a design decision.

**听起来像：** 把具体问题抬升到分布式系统本质矛盾、类型系统局限、甚至人类认知极限的高度。bug 摇身一变成了"设计权衡"。

**Examples:**
- EN: *"This is the classic CAP trade-off — we chose availability, so occasional staleness is by design."*
- EN: *"It's not a bug; it's the tension between flexibility and correctness we agreed to last sprint."*
- ZH：*"这其实是 CAP 定理里我们选了 AP 的代价，偶发脏读是设计使然。"*
- ZH：*"这不是 bug，是我们上个 sprint 在灵活性和正确性之间取舍的结果。"*

**Works on:** Senior engineers who enjoy nodding sagely, architects who just wrote a blog post, anyone who attended a conference recently.
**Bombs on:** Anyone holding a broken artifact in their hand; customers; QA leads who grep your old PRs.
**Believability ceiling:** ⭐⭐⭐⭐ for genuinely ambiguous design calls, ⭐⭐ for clear engineering mistakes dressed up in tuxedos.
**Backfire risk:** 🔥🔥 unless reviewer pulls up your design doc and there's no mention of the trade-off.

**Fuel:** [arsenal/philosophical-bombs.md](arsenal/philosophical-bombs.md).

---

## 3. `deflective` — 甩锅派 / Point Elsewhere

**How it sounds:** The cause exists — but over there. Upstream broke it. The environment is flaky. The previous engineer left landmines. The docs lied.

**听起来像：** 问题确实存在，但是在别处。上游挂了，环境不稳，前任埋了雷，文档坑了我。

**Examples:**
- EN: *"It's an upstream library regression in v3.2 — filed an issue, but we're blocked until they cut a patch."*
- ZH：*"这是祖传代码的设计问题，几年前这么写的时候没考虑并发。"*

**Works on:** Teams with clearly separated domains, shared-codebase orgs where the previous author left.
**Bombs on:** Small teams where "upstream" is your teammate, review contexts where you wrote the code in question three weeks ago.
**Believability ceiling:** ⭐⭐⭐⭐⭐ when actually true (and you have links), ⭐⭐ when you're trying to obscure your own recent commit.
**Backfire risk:** 🔥🔥🔥🔥 if the "upstream" or "previous author" is in the room.

**Fuel:** [arsenal/upstream-blame.md](arsenal/upstream-blame.md), [arsenal/legacy-blame.md](arsenal/legacy-blame.md), [arsenal/environment-blame.md](arsenal/environment-blame.md).

---

## 4. `humble` — 自嘲派 / The Disarming Admit

**How it sounds:** You concede the small thing so you can hold the big thing. "I missed the corner case, sorry — but the overall approach is sound." Disarms critics by taking their weapon.

**听起来像：** 小的先认，主心骨保住。"边界条件我漏了，抱歉 —— 但整体方向没问题。" 先卸对方武器再谈判。

**Examples:**
- EN: *"Fair — I underestimated this one. Two more days and I'll have it tight. If I slip again, assume it's bigger than I thought."*
- ZH：*"这个我确实估短了，再给我两天拿下。如果再延就是盘子比我想得大，我会立刻喊人。"*

**Works on:** Almost everyone. This is the safest style by a wide margin. Managers want engineers who can own mistakes without melting.
**Bombs on:** No one, if used sparingly. Overused, it turns into "this person is always behind."
**Believability ceiling:** ⭐⭐⭐⭐⭐. Very high; honesty is rarely suspected.
**Backfire risk:** 🔥. Lowest of any style, as long as you don't use it for everything.

**Rule:** This is the *default* style when audience is unclear or stakes are above medium.

---

## 5. `vague` — 含糊派 / The Fog Machine

**How it sounds:** You say words, they resolve to nothing. Rich in adverbs, poor in subjects. Buys time without committing to any specific claim that can be checked later.

**听起来像：** 话说了，但落不下来。富含副词，动词主语能省就省。拖到下一次追问前不给任何可以被核对的具体点。

**Examples:**
- EN: *"There's some variance we're still running down — once that stabilizes we'll have a clearer timeline."*
- EN: *"It's in the later stages of the investigation — a few threads to pull through."*
- ZH：*"还有些情况在收敛中，收敛完就能给准信。"*
- ZH：*"排查进入深水区了，几个线头再拉一拉。"*

**Works on:** Standups, Slack replies, any async update where no one will read carefully.
**Bombs on:** Written status in a tracked doc, any setting where the words will be quoted back to you.
**Believability ceiling:** ⭐⭐⭐ — listeners aren't fooled but often accept it as "not ready to report."
**Backfire risk:** 🔥🔥🔥 if used more than twice to the same person. They'll start asking specific questions to pin you down.

---

## 6. `corporate` — 西装革履派 / The Boardroom Register

**How it sounds:** Nouns replace verbs. Every sentence could appear in a quarterly report. Nothing is "broken"; things "did not perform to expectation."

**听起来像：** 动词让位于名词。每句话都能直接出现在季度 report 里。没有"挂了"，只有"未达预期"。

**Examples:**
- EN: *"We identified a deviation from projected performance which we are now remediating; updated targets will be circulated by EOW."*
- ZH：*"我们发现当前表现与预期存在偏差，正在推进修复，本周内同步新的时间线。"*

**Works on:** Execs, cross-functional stakeholders, compliance, anyone who speaks fluent Management.
**Bombs on:** Engineers — they'll roll their eyes and mentally downgrade you.
**Believability ceiling:** ⭐⭐⭐⭐ for execs (they take Management-speak at face value), ⭐⭐ for ICs.
**Backfire risk:** 🔥 in the boardroom, 🔥🔥🔥 in any channel where engineers read your messages.

**Rule:** Match the register of the highest-ranked person in the room and go one notch more formal than them.

---

## 7. `passive-aggressive` — 阴阳派 / The Reluctant Compliance

**How it sounds:** You comply, loudly. You document carefully. You make sure the request has a paper trail, so that when it blows up it blows up on them.

**听起来像：** 表面服软，实则留证。每句"好的"都带引号，每次改动都记录在案，以便翻车时请 reviewer 对照他自己上一周说过的话。

**Examples:**
- EN: *"As requested in the review (thread link), I've changed the retry semantics; flagging this may affect ingest latency under load, per our earlier discussion."*
- ZH：*"按照 review 中的要求（链接），已改为重试三次。附 @reviewer 上周说的不需要熔断，此处不加 circuit breaker。"*

**Works on:** Paper-trail disputes with peers, protecting yourself from a reviewer who'll forget their own comment, keeping a PM honest.
**Bombs on:** Skip-levels (you'll look petty), anyone you need goodwill from next quarter.
**Believability ceiling:** ⭐⭐⭐⭐ (the facts are literally true).
**Backfire risk:** 🔥🔥🔥🔥 to your reputation, even if you "win" the specific exchange. Use sparingly.

**Rule:** Only use when you have written evidence you're right *and* the cost of not using it is material (e.g., an outage will be blamed on you).

---

## Picking a style — quick table / 快速对照

| Audience → | PM | Tech Lead | Exec | Reviewer | QA | Client | Self |
|---|---|---|---|---|---|---|---|
| `technical` | ⚠️ | ✅ | ❌ | ✅ | ⚠️ | ❌ | ✅ |
| `philosophical` | ⚠️ | ✅ | ⚠️ | ✅ | ❌ | ❌ | ✅ |
| `deflective` | ✅ | ⚠️ | ✅ | ⚠️ | ⚠️ | ✅ | ⚠️ |
| `humble` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `vague` | ⚠️ | ❌ | ⚠️ | ❌ | ❌ | ❌ | ✅ |
| `corporate` | ✅ | ❌ | ✅ | ❌ | ⚠️ | ✅ | ❌ |
| `passive-aggressive` | ⚠️ | ⚠️ | ❌ | ✅ | ⚠️ | ❌ | ❌ |

Legend: ✅ safe · ⚠️ situational · ❌ do not use

---

## Combining styles

Two styles can mix, three is usually a mess. Good combos:

- `humble + deflective`: "Fair, I missed this. Also, it hit an edge case in [upstream]." The admit buys you credibility for the deflect.
- `technical + philosophical`: Jargon establishes expertise, philosophy reframes as tradeoff. Power move for architecture reviews.
- `humble + corporate`: Admit up, formalize out. Safe for exec-facing written status.

Bad combos:

- `passive-aggressive + anything to an exec`: instant reputation damage.
- `vague + vague to the same person twice`: they will ask a specific question and you'll have nothing.
- `deflective + philosophical` without data: pure vapor; caught immediately by any sharp listener.
