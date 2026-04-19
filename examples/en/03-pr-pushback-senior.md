# Example 03 — PR pushback from a senior engineer

## User input

> A senior engineer (Marcus) keeps leaving comments on my PR asking me to change the retry logic to use exponential backoff. I intentionally did linear backoff because we had a discussion 3 months ago where we agreed linear was fine for internal services. I don't want to fight him but I also don't want to change it and have the PR sit for another week.

---

## Skill's routing

- **Scenario:** `pr-review-pushback`
- **Audience:** Reviewer (senior engineer, territorial/architect type)
- **User has receipts:** Yes — prior discussion 3 months ago
- **Style pick:** `humble + technical pushback`, with gentle paper-trail reference (NOT full passive-aggressive)

---

## Output

```
Scenario: pr-review-pushback
Audience: Reviewer (senior engineer)
Style:    humble + technical + cite-the-prior-decision

Primary line:
  "Thanks for the comment. I went with linear here based on our
   discussion in [#channel / thread link] back in [month] — the
   agreement was linear is fine for internal services since we control
   both ends. If that reasoning has shifted (e.g., new traffic pattern,
   or we're exposing this path more broadly), happy to reconsider.
   Otherwise keeping linear consistent with sibling services."

Backup lines:
  - (shorter, if you want less text) "Linear matches what we agreed
    on in [link]. Want to change the policy across services or keep
    this one consistent?"
  - (if Marcus seems to have forgotten entirely) "Digging back — we
    settled on linear for internal-only paths [here]. If that context
    has changed I want to hear it."

Ratings:
  Believability:  ⭐⭐⭐⭐⭐   (receipts attached)
  Backfire Risk:  🔥🔥          (any cite-the-decision move risks
                                 reading slightly "told you so")
  Audience Fit:   ✅           (senior engineers respect technical
                                 continuity)

If he pushes back ("things have changed, we should use exponential"):
  "Agreed that's worth discussing. I'd rather make that a
   cross-service policy update than change one PR — want to raise it
   with [TL/arch group] for a broader call?"
  
  This converts "you change yours" into "let's change all of them or
  none." If the argument is strong enough, he'll escalate; if it's
  just preference, it ends here.

Do NOT use:
  - Full passive-aggressive tone (receipts without collegiality);
    Marcus is senior and you'll need goodwill from him again
  - "Per our agreement, I am not changing this" (reads as legalistic)
  - Ignoring the comment (reads as "I disagree but won't engage")
  - "That was a while ago, things might be different now" without
    committing to either keeping it or changing it — just delays
```

---

## Why this shape

**The "right but diplomatic" tightrope:**
You have the receipts. You're right. But being right loudly about a minor technical choice is a reputation tax with a senior you'll need goodwill from. The phrasing does three things:

1. **Credits him** ("Thanks for the comment")
2. **Cites the prior decision** (factual, not accusatory)
3. **Invites re-evaluation** ("if reasoning has shifted")

This is the key move: you're not defending the *code*, you're defending the *prior decision*. If the decision should change, that's a bigger conversation than one PR.

**Why not fully passive-aggressive:**
Full passive-aggressive style (see [styles.md](../../styles.md)) is justified only when the cost of not using it is material. Here, Marcus is being slightly lazy (forgetting the prior decision), not malicious. Humble + cite is enough.

**The escalation trick:**
If he pushes back on merits, the skill's recommended follow-up converts "this PR" into "cross-service policy." Two outcomes, both fine:
- He cares enough to escalate → that's where policy should be decided anyway
- He doesn't care that much → he drops it

Either way, you don't win *or lose* this exchange. You route it correctly.

---

## The cultural note

If this PR review is happening in a Chinese-language team, the phrasing shifts slightly. Chinese engineering culture is somewhat more deferential to senior engineers; the same structure works but the tone softens:

**ZH version:**
> "感谢 review。这里用的是我们 [3 个月前] 在 [链接] 里讨论过的 linear —— 当时的共识是内部服务可以用 linear，因为两端都在我们手里。如果那个前提有变化（比如流量形态变了，或者这个接口开始对外暴露），我改；否则先和同类服务保持一致。"

Same structure, slightly more deferential framing. The key move — citing the prior decision without accusing him of forgetting — translates directly.
