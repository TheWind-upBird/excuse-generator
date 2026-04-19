# Example 05 — Third deadline slip this quarter

## User input

> I estimated the feature as 5 days. It took 9. This is the third time this quarter my estimates have been way off. My manager (Elena) just scheduled a 30-min 1:1 for tomorrow titled "Let's talk about planning." I'm stressed. Help me think about what to say.

---

## Skill's routing

- **Scenario:** `estimation-miss` — and this is a **pattern**, not a one-off
- **Audience:** Manager (1:1)
- **Stakes:** This is a career-signal moment. Excuses that work for a one-off miss don't work for the third. The skill should refuse to generate polished excuses and instead help structure an honest conversation.

**Important:** This is a case where the skill's job is NOT to generate a cover. It's to help the user face the meeting with clarity.

---

## Output

```
Scenario: estimation-miss (PATTERN — third this quarter)
Audience: Manager (Elena), 1:1 tomorrow
Style:    humble + proactive + structural

⚠️ This is a pattern moment. The skill will NOT produce
   polished excuses. Polishing excuses would damage your
   position here. The play is pre-emptive structural honesty.


What to prepare BEFORE the meeting:
  
  1. List the 3 misses. For each, write:
       - Original estimate
       - Actual time
       - What specifically you missed (concretely — see
         scenarios/estimation-miss.md for the "autopsy" template)
  
  2. Look across the three for a pattern. Be specific:
       - Do they share a task type? (e.g., all DB work, all
         touching the payment module, all involving a 3rd-party API)
       - Do they share a failure mode? (e.g., you always estimate
         the happy path and forget testing)
       - Are you estimating solo vs with a peer?
  
  3. Draft a concrete process change based on the pattern.


What to OPEN the meeting with:

  "Thanks for scheduling this. I was going to bring it up myself —
   I've missed three estimates this quarter and I want to take it
   seriously. I spent an hour this morning looking at the pattern.
   Here's what I found: [specific pattern]. Here's what I want to
   try for the next estimate: [concrete process change]. Can we
   pick a checkpoint where you spot-check?"


Ratings:
  Believability: ⭐⭐⭐⭐⭐ (no excuse layer, pure ownership)
  Backfire:     🔥 (this is the career-positive move)
  Fit:          ✅


What to AVOID saying:
  - "The tasks were more complex than expected" (for the third time,
    this reads as pattern-blindness)
  - "I had a lot of interrupts this quarter" (even if true, this
    is the excuse that makes a manager stop trusting you)
  - "Requirements kept changing" (see blacklist — no receipts = no
    use, and even with receipts, three times in a quarter means
    the issue is you weren't raising scope-change flags fast enough)
  - "I've been learning the codebase" (justifiable in month 1,
    not month 3 of a quarter)
  - Any framing that sounds like "not my fault" — managers
    reading "not my fault" three times filed mentally as "can't
    self-calibrate"


What to COMMIT TO, if appropriate:
  - Break down estimates to sub-day granularity before giving dates
  - Pair-estimate with a peer on anything bigger than 3 days
  - Flag ambiguous passages at ticket-grab time, not after building
  - Share estimate breakdown when committing to dates so Elena can
    spot unrealistic assumptions
  
  Commit to ONE or TWO of these, concretely. Don't commit to a list
  of five — that reads as performative.


The key meta-move:
  Your job tomorrow is NOT to escape the conversation. Your job is
  to demonstrate that you understand the pattern as well as Elena
  does, and that you have a plan. Managers are trained to worry when
  they bring up a pattern and the engineer seems surprised by it.
  Being ahead of her on this is the thing that preserves trust.


If Elena pushes: "Are you sure you can get this right next quarter?"
  Do NOT say: "Yes, definitely." (overpromise)
  DO say:    "I can improve. I can't promise zero misses — estimation
              is hard and I'm not going to pretend it isn't. But I
              can promise fewer and a better read when they happen.
              Can we check in halfway through the quarter?"
```

---

## Why the skill refuses to "just help with an excuse" here

The user is asking for help in a situation where the polished-excuse play is actively harmful. Three misses in a quarter is a data point a manager cannot un-see. Trying to excuse the third one will:

1. Be caught (the manager already knows the pattern — that's why the meeting exists)
2. Damage trust (engineers who can't own patterns are the ones who get passed over for promotion / put on PIPs / let go)

The honest, ownership-forward approach is both the ethical move and the career-preserving move. They are the same move here.

**This is what the skill is for at its best:** refusing to generate something that would hurt the user, and instead helping them find a better path.

---

## The script the user can literally run

If the user is stressed and wants a script, here's the concrete version:

**Opening (first 60 seconds of the 1:1):**

> "Hi Elena, thanks for scheduling this. I want to be straight: I missed three estimates this quarter. I looked at them this morning. The pattern I see is [X]. I'd like to change [specific process thing] starting with my next ticket. What do you think?"

**Mid-meeting (when she asks her real question):**

> "How do I know you'll get better?" → "Honest answer: you don't, yet. What I can do is share my estimate breakdowns so you can spot-check, and we can review at sprint mid-point. If the pattern continues, we should talk about whether I should be estimating solo for tasks of this size."

**Ending:**

> "What's one specific thing you want me to do differently on my next ticket?"

The meeting ends with Elena feeling heard, the engineer having ownership of a concrete change, and a checkpoint already scheduled. That's the best-case outcome of this meeting — substantially better than any excuse could get.
