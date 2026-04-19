# Targets — 7 Audiences / 七种听众

An excuse is half content, half audience modeling. The same sentence lands differently on a PM, a tech lead, and a VP. This file describes what each audience actually hears, what they fear, and what they'll forgive.

借口一半靠内容，一半靠"你知道你在对谁说话"。同一句话对 PM、TL、VP 效果天差地别。本文说每种听众真正在听什么、怕什么、能原谅什么。

---

## 1. PM / 产品经理

**What they fear:** Surprises, missed quarter commitments, having to explain to their own boss why the feature isn't shipped.
**他们怕什么：** 突发的坏消息、季度 OKR 掉、向上级解释功能为什么没发。

**What they hear well:**
- Bounded bad news with a revised date: *"Will slip by 3 days. New ETA Friday. Confidence: high."*
- Framing in user-impact language: *"Users won't see anything change on Monday; that's the only visible downside."*
- One-liner status + "I'll ping you when it flips to green."

**What they hear badly:**
- Jargon without translation ("it's a concurrency thing")
- Indefinite delays ("still working on it")
- Big reveals. If it's been broken for a week and you're telling them now, they're angry about the silence, not the bug.

**Forgivable:** Missing an estimate by ~30% if communicated early.
**Unforgivable:** Silent slippage, or discovering a problem from someone else first.

**Default style for PMs:** `humble` primary, `corporate` when written, `deflective` only with receipts.

**Killer line (EN):** *"Good news — it's not a mystery anymore. Bad news — fix is 2 more days. I'll Slack you Wednesday EOD either way."*
**杀手句（ZH）：** *"好消息是原因找到了，坏消息是还要两天。周三下班前一定给你准信，有进展随时同步。"*

---

## 2. Tech Lead / TL / Senior Engineer

**What they fear:** Engineers who don't know what they don't know. Things getting shipped with hidden landmines. Having to rescue your PR at 11pm.
**他们怕什么：** 不知道自己不知道什么的工程师、带着定时炸弹进 main 的代码、半夜帮你救场。

**What they hear well:**
- Specific diagnosis or a specific hypothesis + what you tried
- Honest "I'm stuck" with a precise boundary: "I've tried X, Y, Z, got stuck at W"
- Technical detail that demonstrates you understand the problem's shape

**What they hear badly:**
- Handwaving ("some kind of threading issue")
- Over-confidence without data
- Any suggestion you're hiding something from them

**Forgivable:** Not knowing. Being wrong. Taking longer than expected.
**Unforgivable:** Pretending. Trying jargon you don't own. Fudging postmortem root cause.

**Default style for TLs:** `humble + technical`. Be honest about what you know, specific about what you don't.

**Killer line (EN):** *"I've narrowed it to the retry path — but I can't repro without prod traffic shape. Want to pair on it or should I request a staging replay?"*
**杀手句（ZH）：** *"问题已经缩到 retry 那一段，但本地复现不出来，需要 prod 流量 shape。要一起 pair 一下还是我去申请一个 staging replay？"*

---

## 3. Exec / VP / Director / 老板

**What they fear:** Public surprises, things that land on their own performance review, having to explain in a board meeting.
**他们怕什么：** 公开场合的意外、影响自己 KPI 的东西、董事会上被追问。

**What they hear well:**
- Numbers, projections, scope of impact ("affects 0.3% of requests for ~4 hours")
- Confidence framing ("high confidence resolved by Thursday")
- Clear ownership statement ("I'm running point; @seniorEng is backup")
- Short. Very short.

**What they hear badly:**
- Technical detail. You lost them at "mutex."
- Uncertainty language. "Probably" is more alarming than "will."
- Long messages. Three lines is the budget.

**Forgivable:** Problems. They run a business, problems are the product.
**Unforgivable:** Surprises. Being told in public what they should have known in private.

**Default style for execs:** `corporate` written, `humble` if spoken. Never jargon.

**Killer line (EN):** *"Migration is behind by 2 days. No customer impact. Confidence high for Thursday. I'll update you once Friday morning."*
**杀手句（ZH）：** *"迁移延迟两天，无线上影响，周四大概率完成，我在盯。周五上午向您同步一次。"*

---

## 4. Reviewer / Code Reviewer

**What they fear:** Their own name on a PR that turns out bad. Missing something the junior snuck in. Wasting 30 min on a conversation that should have been 2.
**他们怕什么：** 审过的 PR 出事、漏了别人夹带的私货、2 分钟能说完的事拉扯成半小时。

**What they hear well:**
- Direct engagement with their comment: "You're right about X, I pushed a fix. For Y, here's my reasoning — happy to change it if you still disagree after reading this."
- Acknowledgment that they spent time
- Technical pushback that shows you read their comment carefully

**What they hear badly:**
- Ignoring a comment (silence reads as "I disagree but won't say so")
- "Will fix in a follow-up" when it could be fixed now
- Capitulating without actually understanding

**Forgivable:** Disagreeing. Pushing back. Taking a few rounds.
**Unforgivable:** Sneaky. Shipping after review without addressing comments. Quietly reverting their suggestion after merge.

**Default style for reviewers:** `humble + technical` for valid critique, `passive-aggressive` only when you have written evidence on your side and the issue is material.

**Killer line (EN):** *"Fair call on the null guard. For the retry count — I intentionally kept it at 3 based on the ADR from Q1 (link). If you still want 5, I'm fine changing it but want to flag the reason."*
**杀手句（ZH）：** *"null check 你说得对，已补。重试 3 次是按 Q1 那篇 ADR 定的（链接），如果你还是想要 5，我改，只是先把理由摆在这里。"*

---

## 5. QA / Testing

**What they fear:** Being blamed for not catching something. Getting a "it works on my machine" reply.
**他们怕什么：** 被认为"你怎么没测出来"、收到"我这边好的"回复。

**What they hear well:**
- Acknowledgment that their bug report is valid and actionable
- "Repro steps match — reproduced locally. Root-causing now."
- Thanks, specifically

**What they hear badly:**
- "Works on my machine"
- "Are you sure you followed the steps?"
- Silence on a ticket they filed a week ago

**Forgivable:** Needing clarification, taking a while, disagreeing on severity.
**Unforgivable:** Implying the bug is QA's fault for testing "wrong."

**Default style for QA:** `humble`. They're usually right; when they're not, be specific about why.

**Killer line (EN):** *"Confirmed, thanks for the clean repro. Tracing now — will ping you once I have the root cause."*
**杀手句（ZH）：** *"复现了，感谢你给的清晰重现步骤。正在定位，找到原因同步你。"*

---

## 6. Client / External Customer

**What they fear:** Being lied to, service interruption, having to explain your outage to *their* boss.
**他们怕什么：** 被忽悠、服务中断、他们自己的老板问起来没法交代。

**What they hear well:**
- Concrete impact statement: what's broken, what's not, what you're doing
- Timelines with dates, not "soon"
- Ownership language ("we are responsible and are working on it")

**What they hear badly:**
- Internal jargon ("a microservice dependency failure")
- Blame ("this was our provider's fault")
- Apology without action

**Forgivable:** Problems that get fixed.
**Unforgivable:** Lying. Being told by their team, not yours.

**Default style for clients:** `corporate + humble`. Formal, brief, with concrete commitment.

**Killer line (EN):** *"API returned 502s from 14:00–14:22 UTC. Root cause identified; safeguard deployed at 14:35. Post-incident summary within 48 hours."*
**杀手句（ZH）：** *"14:00–14:22 UTC 接口返回 502，原因已定位，14:35 上线了防护措施。48 小时内出事后分析。"*

---

## 7. Self / 自己

**What you fear:** Imposter syndrome, starting to believe you're terrible at your job, the weight of the thing you can't fix.
**你自己怕什么：** 冒名顶替综合征、开始相信自己真的不行、改不动的事越积越多。

**What helps:**
- Giving yourself permission to say "this is just hard" — sometimes it really is
- Naming the specific blocker instead of generalizing ("I don't know X" beats "I'm bad at this")
- Time-boxed decision: "I'll try Z for 2 more hours, then escalate / switch approach"

**What doesn't:**
- Catastrophizing ("I'll never understand distributed systems")
- Comparing to the 10x engineer on your team
- Reading engineering Twitter at 11pm

**Forgivable:** Everything. You're talking to yourself.
**Unforgivable:** Nothing.

**Default style for self:** `humble + honest` with a touch of `philosophical` to zoom out.

**Killer line (EN):** *"Not my best week. This is one hard bug, not a verdict on me. I'll escalate tomorrow if I'm not through the repro by lunch."*
**杀手句（ZH）：** *"这周状态不太好，但这就是个硬 bug，不是我整个人不行的证据。明天午饭前如果还没复现到，就去求援。"*

---

## Audience inference — if the user didn't specify

Rough heuristics:

| Clue from user | Likely audience |
|---|---|
| "my PM", "product", "standup update" | PM |
| "tech lead", "senior", "my lead", "架构师" | Tech Lead |
| "VP", "director", "manager's manager", "老板", "CEO" | Exec |
| "reviewer", "PR comment", "this reviewer says" | Reviewer |
| "QA filed", "testing says", "bug report from QA" | QA |
| "client", "customer", "user complained" | Client |
| "for me", "help me feel ok", "自己" | Self |

If none match, ask: *"Who's going to read this — PM, tech lead, or someone higher up?"* This single question changes almost everything about the output.
