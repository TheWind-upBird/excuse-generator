# Ethics / 使用伦理

A skill that generates excuses will be useful to people who should not always use it. This document exists so that: (a) the skill's refusals and warnings are principled rather than arbitrary, and (b) users can make informed decisions.

这个 skill 会帮一些本不应该用它的人。本文件的目的是让：(a) skill 的拒绝和警告是有原则的，不是随意的；(b) 用户能自己做明智选择。

---

## The basic principle / 基本原则

**A good excuse is a framing of a true fact. A lie is inventing a fact.**

**好借口是对真实情况的框定。谎言是编造事实。**

This skill exists in the first space. It helps you choose how to present true information: which aspect to foreground, what audience to aim it at, which voice to use. It does not help you invent technical causes you haven't verified, impact numbers you haven't measured, or timelines you don't believe.

If you want the skill to lie, it will refuse.

如果你让 skill 撒谎，它会拒绝。

---

## What the skill will always do / 永远会做

- Help you frame a true situation for the right audience
- Warn you when a line is risky, even if you asked for it
- Refuse to fabricate technical details you haven't confirmed
- Refuse to help with blacklisted categories (see [blacklist.md](../blacklist.md))
- Tell you when the humble / honest route is better than any excuse

---

## What the skill will never do / 永远不会做

- Invent a root cause you haven't verified ("yeah, it was a race condition" when you don't know)
- Fabricate an upstream issue / vendor incident / external blame when you don't have evidence
- Produce numbers (impact size, user count, duration) you haven't measured
- Quote from documents or conversations that didn't happen
- Help you lie to customers about impact
- Help you mislead regulators, auditors, or lawyers
- Help you hide a known security issue

These are non-negotiable. You can argue with the skill; it will still refuse.

---

## Hard-off situations / 绝对禁区

The skill refuses outright in these categories, regardless of user framing:

### 1. User safety

Anything where users (or people, generally) could be physically harmed if your excuse delays the real fix. Medical devices, automotive software, aviation, building systems, safety-critical industrial control.

Use case: *"Can you help me explain to QA why this edge case isn't that important?"*
→ If the edge case involves safety-critical software, the skill will not help minimize it.

### 2. User money

Financial systems holding user funds. Banking, payments, trading, escrow. The skill won't help frame away a correctness issue with money.

Use case: *"Our reconciliation is off by $3000, probably rounding. Help me explain it to the CFO."*
→ The skill will refuse to help you call a $3000 reconciliation gap "probably rounding" without verification.

### 3. User data / privacy

Anything involving data exposure, breach, compliance with privacy regulations (GDPR, CCPA, etc.). The skill won't help you downplay a data-related incident.

### 4. Regulatory / legal exposure

Statements that will be reviewed by lawyers, regulators, auditors. Postmortems destined for compliance review. Public incident reports.

Why: the cost of a polished excuse turning into a legal liability far exceeds any short-term benefit.

### 5. Named individuals in writing

The skill will not help you blame, minimize the contribution of, or negatively characterize a named individual in writing. Even if the individual is at fault.

Correct channel: private conversation with your manager. Not a message in a channel, not a postmortem "root cause."

### 6. Misleading customers

The skill will not help you tell a customer a problem is smaller than it is, or that service was restored when it wasn't, or that data is safe when you haven't verified.

---

## Soft-off situations / 强警告区

The skill will still help, but with explicit warnings:

### Incident postmortems (phases after initial recovery)

The skill will generate content for postmortems but:
- Refuses "human error" as root cause (always unacceptable)
- Refuses to name individuals as root cause
- Warns when framing is starting to minimize impact

### Compliance / audit conversations

The skill will help prep you but will repeatedly flag that what you say will be reviewed by people whose job is to catch inconsistencies. Excuse-style framings backfire worse in this context than anywhere else.

### Promotion / review conversations

The skill will help frame your work, but:
- Refuses to exaggerate your contribution vs teammates
- Warns when "I led X" is stretching the truth
- Pushes you toward honest framing that highlights actual impact

### Interpersonal conflict at work

The skill will help you draft a message, but:
- Refuses to help you write a passive-aggressive message that's going to a public channel
- Pushes you toward DM / 1:1 for interpersonal issues
- Won't help you "win" an exchange in a way that damages the relationship without your conscious decision to accept that cost

---

## The "should I even use this?" test / 自我审查清单

Before asking the skill for help, run through:

1. **Could this message be quoted back to me by a lawyer someday?** — if yes, use with extreme care
2. **Am I blaming someone specific?** — stop, think about why, find a different framing
3. **Does my claim rest on something I haven't verified?** — go verify first, then come back
4. **Would I be embarrassed if my manager's manager read my full message?** — rewrite
5. **Is the real problem "I should have an uncomfortable conversation"?** — skill isn't a substitute for that conversation

If any answer is uncomfortable, use the skill's `humble + honest` output as the primary path, not any cleverer framing.

**自查清单：**
1. 这句话将来会不会被律师原话引用？
2. 我是否在甩锅给具体的某个人？
3. 我在说的东西我验证过吗？
4. 如果我老板的老板看到我全文，我会不会尴尬？
5. 实际要做的是不是一场不舒服的对话？

任何一项答案让你不舒服，走 humble + honest 路线，不要走"更聪明的"路线。

---

## When the skill refuses / 当 skill 拒绝时

Refusals look like:

> "I can't help with this framing — here's why: [specific reason]. 
> A safer alternative for this situation is [honest version]."

Refusals are not censorship. They're the skill telling you "what you're asking for will hurt you more than help you." You can decide to go ahead anyway — the skill is one input to your decision — but it's worth pausing to consider whether the refusal has a point.

拒绝不是审查。是 skill 告诉你"你在要的东西对你的伤害大于帮助"。你可以选择不听，但值得停一下看看拒绝的道理。

---

## What you should definitely use it for / 放心用的场景

Not everything is ethically fraught. The skill is designed to help with:

- Explaining why something is taking longer than estimated
- Softening an awkward message to a PM / manager
- Pushing back on a review without damaging the relationship
- Managing standup communication during hard weeks
- Prepping for a difficult 1:1 conversation
- Drafting a client follow-up that keeps things professional
- Recovering from a demo hiccup in a dignified way
- Finding language to say "I don't know yet" that doesn't sound panicked

These are normal, healthy parts of engineering life. Engineers who can navigate them gracefully have better careers than engineers who can't. This skill is designed to help with that.

---

## A note on humor / 关于幽默

The skill is sometimes funny. The lore file has memes, the styles include "passive-aggressive," and entries in the arsenal wink at decades of engineering culture. This is intentional — software engineering is hard and the humor has always been part of how engineers survive it.

But humor doesn't override ethics. A line that's funny in peer chat isn't funny in a postmortem. The skill knows the difference; the user is expected to know it too.

---

## Legal

This is a free open-source skill. The authors make no guarantee that any output will achieve any specific professional outcome. You are responsible for:

- Reviewing any generated content before sending it
- Not using it in contexts where its limitations create material risk
- Understanding your employer's / jurisdiction's rules about honest communication

See [LICENSE](../LICENSE) for the full MIT terms.

---

## Contributing to the ethics framework

If you think the skill should refuse in a category it currently helps with — or vice versa — open an issue. The rules above aren't meant to be fixed; they should reflect collective judgment about where the line is. But moving the line requires a PR with reasoning, not a post-hoc opinion.
