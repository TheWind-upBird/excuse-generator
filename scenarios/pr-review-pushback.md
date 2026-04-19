# Scenario: PR review pushback / 代码评审被怼

**Situation:** A reviewer left comments you don't agree with, or nitpicks you find excessive, or a senior engineer is questioning your approach. You want to push back without starting a war.

**处境：** Reviewer 留了你不认可的评论、吹毛求疵的小修改建议、或者资深工程师质疑你整体方案。你想反驳，但不想开战。

---

## Trigger phrases

- "reviewer said X and I disagree"
- "the review is getting into the weeds"
- "senior keeps asking me to change Y"
- "被 reviewer 怼了"、"PR 上吵起来了"、"review 拉锯"

---

## Read the reviewer first / 先读 reviewer

Different reviewers are playing different games. Identify which:

| Reviewer type | What they want | How to respond |
|---|---|---|
| **The pedant** | Consistency; they like rules | Cite a style doc, or concede small things |
| **The architect** | Long-term health | Engage on design, show you see bigger picture |
| **The risk-averse** | Nothing breaking | Show test coverage, add safeguards |
| **The territorial** | Control over their module | Ask genuinely, invite them to the design |
| **The performative** | Looking thorough to skip-level | Respond substantively; their boss is reading |
| **The actually-right** | The code to be correct | Change it, thank them |

---

## Primary lines by situation / 各情境推荐主线

### → You agree but want to defer the change (humble + deflective-to-ticket)

**EN:**
> "Fair point — I agree this would be better. Let me file a follow-up ticket and link it here; I want to keep this PR focused on [original goal]. Will tag you on the ticket."

**ZH：**
> "你说得对，这样确实更好。我开一个 follow-up ticket 链在这里，这个 PR 想先聚焦在 [原本的目标] 上。新 ticket 会 at 你。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 (only if you don't actually file the ticket) · Fit ✅

**Hard rule:** File the ticket within 24 hours. Otherwise you just lied.

---

### → You disagree on substance (humble + technical pushback)

**EN:**
> "I see what you're pointing at. I went with [current approach] because [reason — ADR link / constraint / benchmark]. Happy to change if you still think the other way is better after that context, but wanted to share the reasoning first."

**ZH：**
> "我看到你的点了。我用当前方案是因为 [具体理由 — ADR 链接 / 约束 / benchmark 数据]。如果你在看完这个理由之后还是觉得另一种更好，我改；但想先把理由摆出来。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works:** Acknowledges their point ≠ agrees with it. Offers a rational path forward. Invites them to engage rather than fight.

---

### → The review is nitpicking (humble + slight redirect)

**EN:**
> "These are good micro-improvements — I'll take all the naming suggestions. For the structural comments, can we break those into a follow-up review cycle? I want to get the blocker fix merged first."

**ZH：**
> "这些微调都挺好 —— 命名相关的我都改。结构性的能不能下一轮 review 再搞？想先把阻塞的修复 merge 掉。"

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥🔥 · Fit ✅

**Warning:** Only works if there's a real blocker urgency. Otherwise you're dodging review.

---

### → Senior engineer questioning overall approach (humble + invite pairing)

**EN:**
> "I want to make sure we agree on direction before I keep iterating on this PR. Do you have 15 min to walk through the design? If after that you still think [alternative], I'll rewrite. But I don't want to ping-pong comments."

**ZH：**
> "想先确定方向再继续改这个 PR。你方便聊 15 分钟把设计过一遍吗？聊完如果还是觉得要 [另一种方案]，我重写。不想在评论里来回拉扯。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works:** Moves async PR conflict into sync conversation. Usually resolves in 15 minutes what async would take 3 days.

---

### → You're right and have receipts (passive-aggressive, carefully)

**EN:**
> "Thanks for the comment. Per the discussion in [link] on [date], we agreed on [current approach] for [reason]. If that reasoning has changed, happy to revisit, but flagging the prior decision so we don't re-litigate it here."

**ZH：**
> "感谢评论。参考 [链接] 里 [日期] 的讨论，我们当时定的是现在这个方案，原因是 [理由]。如果那个结论需要更新，可以重新讨论；先把当时的决定贴出来，避免重复讨论。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥🔥 (passive-aggressive always risks reputation) · Fit ⚠️

**Warning:** Use only when:
1. You have a real link to a real prior decision
2. Reviewer is likely to have forgotten it
3. The cost of re-arguing is material

Do not use on skip-levels or close collaborators. Wins the exchange, loses relationship points.

---

## Backup lines by style

### Technical — when they don't have the full picture

**EN:** *"The benchmark shows this path is 3x faster under our actual traffic shape. I can share the numbers."*
**ZH：** *"Benchmark 显示这个路径在我们的实际流量下快 3 倍。可以把数据发你。"*

### Deflective — when the constraint is external

**EN:** *"I'd love to use that pattern, but we're constrained by [library version / team convention / legacy system behavior]."*
**ZH：** *"我也想用那个模式，但受限于 [库版本 / 团队惯例 / 老系统行为]。"*

### Philosophical — for architecture debates

**EN:** *"This is the classic build-vs-buy tension. I picked buy because [X]. I'm open to build if you think X has shifted."*
**ZH：** *"这是典型的自研 vs 复用的取舍。我选了复用，因为 [X]。如果你觉得 X 变了，可以自研。"*

---

## When it escalates / 争吵升级

### If reviewer doubles down with emotional pushback

Don't match. Go humble + offer to take it offline.

> "I think we're talking past each other a bit. Can we do a 10-min call? I'd rather not do this in PR comments."

> "我们好像有点在各说各的。能不能打 10 分钟电话？不想在 PR 评论里继续。"

### If it's blocking the merge and you need to ship

**Option 1:** Ship with dissent noted.
> "Merging with [reviewer]'s comments noted in the PR description. Follow-up ticket: [link]."

**Option 2:** Escalate to tech lead with clean framing.
> "[TL], I'm stuck on this PR. [Reviewer] wants X; I did Y for [reason]. Short of further rounds, can you arbitrate?"

Never: merge silently over unresolved objections.

---

## When you're actually wrong / 其实是你错了

The grown-up move is fast concession.

**EN:** *"You're right — that would break under [case they pointed out]. Pushing a fix now."*
**ZH：** *"你说的对 —— 在 [他指出的情况] 下会挂。正在修。"*

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

The ability to concede cleanly is a career-building trait. Most engineers can't. Being the one who can is free reputation.

---

## Do NOT use / 禁用

- ❌ Responding after merge to reopen the fight
- ❌ Silently reverting the reviewer's accepted suggestion post-merge
- ❌ "Per company policy we don't do [X]" without the policy link
- ❌ "That's your opinion" in any form
- ❌ Mocking the reviewer's experience level (career-limiting)
- ❌ Personal pronouns in critique ("your suggestion is wrong" → "this suggestion has a downside in X")

- ❌ Merge 之后再翻旧账
- ❌ Merge 之后偷偷把 reviewer 的改动再改回来
- ❌ "公司规范不允许 [X]" 且没有规范链接
- ❌ "那只是你的看法" 的任何变体
- ❌ 嘲讽 reviewer 的经验（非常伤）
- ❌ 用"你"开头的攻击（"你的建议有问题" → "这个建议在 X 情况下会有问题"）
