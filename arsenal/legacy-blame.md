# Arsenal: Legacy Blame / 甩给祖传代码

Blaming code that predates you, the team, or the company's current culture. The rhetorical move is clean: *"I'm dealing with what I inherited."*

甩锅给你来之前就存在的代码、团队、或公司旧文化。修辞路径是："我在处理我接手的东西。"

---

## The legacy spectrum / 祖传光谱

Not all "legacy code" is equal. Different ages carry different rhetorical weights:

| Legacy age | Example | Believability | Social acceptability |
|---|---|---|---|
| Pre-company | Acquired codebase | ⭐⭐⭐⭐⭐ | Universally forgivable |
| Pre-team | Code from before current team existed | ⭐⭐⭐⭐⭐ | Very acceptable |
| Pre-you | Predecessors left the code and the company | ⭐⭐⭐⭐ | Acceptable if true |
| Pre-current-process | Before ADRs, code review, linting | ⭐⭐⭐⭐ | Acceptable |
| Pre-refactor | Before the "big refactor" everyone agreed on | ⭐⭐⭐ | Situational |
| 2+ years old | No specific migration marker | ⭐⭐⭐ | Weakening |
| Last year | Written by a current teammate | ⭐⭐ · 🔥🔥🔥 | Risky |
| Last quarter | Written by someone still on the team | ⭐ · 🔥🔥🔥🔥 | Almost never OK |
| Last month | You wrote it | ⭐ · 🔥🔥🔥🔥🔥 | Absolutely not |

**Rule:** The person who wrote the code being called "legacy" should either be (a) not findable, or (b) fine being called that. Otherwise it's backstabbing dressed up as diagnosis.

**规则：** 被你说成"祖传代码"的那段代码的作者要么 (a) 找不到了、要么 (b) 自己也接受这个说法。否则就是带包装的背刺。

---

## Ready-to-use lines / 即用即走

### When legacy really is legacy

**EN:**
- *"This module predates anyone currently on the team — touching it needs care."*
- *"This was written in the [old framework / pre-async / monolith] era and hasn't been migrated."*
- *"The design decisions here were made before we had [ADRs / design review / linting]."*
- *"Original author left in [year]; the intent behind the [X] is lost to history."*

**ZH：**
- *"这段是祖传代码，团队现在的人都没写过。"*
- *"这个模块是 [老框架/同步时代/单体时期] 写的，一直没迁移。"*
- *"这里的设计决定是在我们有 [ADR/设计评审/lint] 之前做的。"*
- *"原作者 [年份] 就离职了，[X] 背后的意图已经失传。"*

**Believability:** ⭐⭐⭐⭐⭐ · **Backfire:** 🔥 (when actually true)

---

### When legacy is *your* code (don't, but if you must)

This is the careful version. Do not say "legacy." Say "earlier."

**EN:**
- *"My earlier pass on this didn't account for [condition I now understand better]."*
- *"The approach I took when I first wrote this doesn't handle [new case]."*

**ZH：**
- *"我之前写这块的时候没考虑到 [现在才明白的条件]。"*
- *"我最初写这个用的方法不适合 [新出现的 case]。"*

**Why the phrasing change:** "Legacy" implies *someone else's fault*. "My earlier pass" is ownership-preserving while still acknowledging the code was younger-you.

---

## Chinese-specific: 祖传代码 family / 中文特色

Chinese tech discourse has a richer "old code" vocabulary than English. Each term carries slightly different connotation:

| Term | Feel | English closest |
|---|---|---|
| 祖传代码 | Reverent + resigned; an heirloom you can't throw out | "ancestral code"; no exact English equivalent |
| 上古代码 | Ancient; predates modern tools | "ancient code" |
| 遗留代码 | Neutral technical | "legacy code" |
| 历史包袱 | Burdensome; implies weight | "historical baggage" |
| 屎山 | Derogatory; pile of shit | "shit mountain"; strong, internal-only |
| 老代码 | Casual; just old | "old code" |

**Rule of use:**
- 祖传代码 / 遗留代码 / 历史包袱 — acceptable in most professional settings
- 上古代码 — casual; slightly jokey
- 老代码 — safe; bland
- 屎山 — only in peer chat, never with PM / exec / client

**English-world tip:** If you work cross-culturally and say *"祖传代码"* in a mixed conversation, the English-natives might not catch the particular resigned-reverent flavor. A closer paraphrase in English: *"Nobody touches that. It just works and we don't ask why."*

---

## Legacy blame variants for specific situations

### A bug is in legacy code

**EN:** *"Tracing the bug into [module], which is [pre-X] code. I want to be careful here — this module is called from [N] places and I'd rather fix the specific path than refactor broadly."*

**ZH：** *"bug 追到了 [模块]，那块是 [某时代之前] 的代码。想慎重点 —— 这模块被 [N] 处调用，我想只修具体路径，不做大范围重构。"*

**Why:** Even if the legacy code is bad, ripping it out without a plan is riskier than leaving it. Framing your restraint as discipline lands well.

---

### Legacy code is blocking a feature

**EN:** *"The feature needs [X] from [module], but [module] doesn't support [pattern] the way newer code does. Two options: (a) extend the legacy module — [N] days with [risk], or (b) build a side path — [M] days with [tradeoff]."*

**ZH：** *"新功能需要 [模块] 里的 [X]，但 [模块] 不支持 [模式]，不像新代码那样。两条路：(a) 扩展旧模块 —— [N] 天，风险 [风险]；(b) 开旁路 —— [M] 天，代价 [代价]。"*

**Rule:** Give options. Legacy blockers are frequently real; the value of bringing this up is converting them from "excuse" into "product decision."

---

### Legacy code's test coverage is terrible

**EN:** *"[Module] has [X]% test coverage. Making changes without adding tests first is risky; I'd like to add a [regression test / golden file test] covering [specific behavior] before I touch the logic."*

**ZH：** *"[模块] 的测试覆盖率是 [X]%。直接改风险很大，我想先加个 [回归测试/黄金输出测试] 覆盖 [具体行为]，再动逻辑。"*

---

### Legacy code has no documentation

**EN:** *"There's no ADR / design doc for this module. I'm going to write up the current behavior as I understand it before making changes, and drop it in [docs location] — so we have *something* next time."*

**ZH：** *"这模块没有 ADR 或设计文档。我打算先把我理解的当前行为写出来，放到 [文档位置] —— 下次有人碰这块起码有参考。"*

**Double value:** Legitimate reason to spend time reading code *and* you leave the codebase better than you found it. Strong positive signal.

---

## Escalation paths / 被追问升级

### They ask: "Why hasn't this been cleaned up before?"

Honest answer:

**EN:** *"Because it works. Rewriting carries risk without clear user-facing benefit. I'm only touching it now because [X] made it necessary."*

**ZH：** *"因为它能跑。重写有风险、没直接用户收益。我只是因为 [X] 现在必须动。"*

This is usually true. Managers often respect engineers who *don't* feel compelled to rewrite everything they touch.

---

### They ask: "Should we just rewrite the module?"

Evaluate honestly. Rewrite answers are usually wrong in the first five minutes of thinking:

**EN:** *"Tempting, but rewrites of [this size] usually take 3x the estimate. Before committing, I'd want: (a) clear test coverage of current behavior, (b) a migration plan, (c) agreement on who owns the rewrite. Otherwise we're adding a second version rather than replacing."*

**ZH：** *"诱惑很大，但这个规模的重写通常花 3 倍预估时间。决定之前要先有：(a) 当前行为的测试覆盖；(b) 迁移计划；(c) 谁负责重写的共识。不然就是新旧两版都留着。"*

---

### They ask: "Did you write this legacy code?"

If yes, own it fast:

**EN:** *"Yeah, I wrote that — probably a year ago. I've learned since. I can refactor or patch, let's decide together."*

**ZH：** *"是我写的，大概一年前。后来学了不少。可以重构或打补丁，一起定。"*

If it's awkward because you were recently hired and don't know: *"Let me check the git blame."* Then actually check, and come back with the answer.

---

## Phrases that poison legacy blame / 让祖传甩锅变味

Avoid:

- *"Whoever wrote this was an idiot."* (career-limiting)
- *"Classic [old developer archetype] code."* (implies a kind of engineer is bad)
- *"I can't believe this made it to production."* (implies review process was bad; don't)
- *"This should be in a museum."* (funny once, annoying twice)
- *"Nobody writes code like this anymore."* (condescending)

中文版：
- *"写这代码的人是个脑瘫"* (别说，真的别)
- *"典型的 [某种老工程师] 风格"* (暗示某类工程师都差)
- *"这东西怎么过的 review"* (暗示 review 也差)
- *"这玩意应该进博物馆"* (笑一次可以，常说招人烦)
