# Example 01 — Bug stuck, PM asking

## User input

> I've been on this database migration bug for 3 days. Standup's in 20 minutes. My PM Sarah is going to ask me for the 4th time when it'll be done. I genuinely don't know. I ruled out the NULL-handling yesterday and I'm in the middle of testing whether it's a collation issue but I haven't repro'd it in staging yet. Help.

---

## Skill's routing

- **Scenario:** `bug-stuck` (with overlap on `deadline-missed` since it's the 4th time being asked)
- **Audience:** PM (Sarah, previously told twice)
- **Previous attempts:** 3 days in, 3 prior unsatisfying updates — credibility budget is thin
- **Style pick:** `humble + specific` — vague won't survive a 4th round; jargon won't land on PM

---

## Output

```
Scenario: bug-stuck (with overlap on deadline-missed, update cadence)
Audience: PM (Sarah)
Style:    humble + specific + bounded

Primary line:
  "Sarah, honest update — 3 days in, still open. What I've ruled out:
   NULL handling. What I'm testing now: collation mismatch on old rows.
   Confidence I'll know by EOD whether it's that: high. If it's NOT
   that by EOD, I'll pair with [senior eng] tomorrow morning. Expect
   a clear go/no-go by tomorrow noon."

Backup lines:
  - (shorter, for async) "Collation hypothesis in progress. EOD update
    either way, and I'll loop in [senior eng] tomorrow AM if I'm not
    through."
  - (if she asks in private) "3 days is longer than this should take —
    I know. The issue is weirder than it looked. Asking for help first
    thing tomorrow if I don't crack it today."

Ratings:
  Believability:  ⭐⭐⭐⭐⭐   (specific hypothesis, named escalation)
  Backfire Risk:  🔥           (grounded in actual work)
  Audience Fit:   ✅           (PM gets a timeline and a ceiling on ambiguity)

If she pushes back ("but when will it actually be done?"):
  "I can't promise a fix date today without guessing. I CAN promise
   you'll have a trustworthy date by tomorrow noon. Pairing with a
   senior is how we lock that down."

Do NOT use:
  - "Race condition" without a sequence diagram (classic trap here —
    collation mismatch sounds adjacent to timing issues but isn't one)
  - Any framing that makes this sound almost-fixed. You're on your
    4th update. "Almost done" now lands as dishonest even if true.
  - "Environment issue" — you haven't narrowed it to environment
```

---

## Why this shape

**The 4th-ask problem:**
Sarah has been told "still working on it" three times. Another vague update will damage trust. The fix is not better vague words — it's pre-committing to an escalation and a hard checkpoint. "By tomorrow noon, you will have a trustworthy answer" gives her control, even if the answer is "still not fixed."

**Why include what you ruled out:**
Names progress. "Ruled out NULL handling" is evidence you're actually working, not flailing. Without it, the answer sounds like another "still on it."

**Why pre-commit to pairing tomorrow:**
PMs want to know the path terminates. "I'll pair with [senior]" gives the problem a ceiling — it cannot stay mysterious past tomorrow morning. This is what converts "stuck" into "stuck with a plan."

**Why NOT use deflective style:**
You don't have evidence this is an upstream / environment / external problem. Using deflective without evidence = 🔥🔥🔥🔥. Going specific-and-humble is both more truthful and safer.

---

## Contrast: what the skill would refuse

A user asking for "something that just makes Sarah stop asking" would be pointed to this as the ceiling — trying to go more vague / more deflective than the above would cross into 🔥🔥🔥🔥 territory given how many rounds have already happened.
