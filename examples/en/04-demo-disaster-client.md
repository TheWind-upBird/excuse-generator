# Example 04 — Demo crashed on a client call

## User input

> We just finished a Zoom call with a prospective client. The demo of our new analytics feature froze and then errored out, twice. The sales lead on our side (Priya) and the client's VP of Data were both on the call. The CEO CC'd me "let's debrief in an hour." I need to send Priya and the client each something before that debrief. And I genuinely don't know what went wrong — the thing worked in rehearsal yesterday.

---

## Skill's routing

- **Scenario:** `demo-disaster` — Moment 1 has passed (live recovery), we're in Moment 2 (immediate debrief)
- **Audiences:** Two separate messages needed — Priya (internal, teammate) + client VP (external, client)
- **CEO debrief is also scheduled** — a third audience in 1 hour
- **User doesn't know cause yet** — hard rule: do not fabricate

---

## Output

```
Scenario: demo-disaster (moment 2 — within 30 min)
Audiences: THREE distinct messages:
  a) Priya (internal sales lead) — teammate, needs candor + plan
  b) Client VP (external) — needs professional apology + concrete follow-up
  c) CEO prep (for upcoming debrief) — needs known facts, known unknowns

Style:
  a) Priya: humble + specific
  b) Client: corporate + humble
  c) CEO: humble + specific, no speculation


a) Message to Priya (Slack DM, within 10 min):
   "Priya — sorry that was rough. Genuinely don't know root cause yet.
    Working on it right now; expect to have an answer before the
    CEO debrief. I'll draft a client follow-up message; want to OK
    it with you before it goes out?"

b) Message to client VP (email, within 30 min — run past Priya first):
   "[Client VP], apologies for the issue during today's call. The
    demo hit an environmental problem we are investigating. I will
    send you a recording of the full flow working correctly within
    24 hours, along with a written walkthrough of the analytics
    features we were going to show. Happy to reschedule a live
    session once we've verified the environment."

c) Notes for CEO debrief (prep, for your own use):
   Known facts:
     - Demo failed twice on [specific step]
     - Rehearsal yesterday worked on same machine, same flow
   Known unknowns:
     - Root cause (investigating now)
     - Whether the broken behavior is in the demo environment or
       could affect prod
   What I'll commit to:
     - Root cause + remediation in writing within [time]
     - Environmental dry-run before next client live session
   What I won't commit to yet:
     - Specific root cause until I've looked

Ratings:
  Priya message:
    Believability: ⭐⭐⭐⭐⭐ · Backfire: 🔥 · Fit: ✅
  Client message:
    Believability: ⭐⭐⭐⭐ · Backfire: 🔥🔥 (if "environmental"
      turns out to be false, this needs correcting) · Fit: ✅
  CEO prep:
    Believability: ⭐⭐⭐⭐⭐ (facts + honest unknowns) ·
    Backfire: 🔥 · Fit: ✅

If CEO asks "what was the root cause?" and you still don't know:
  "I don't yet — the team is on it now. I'll send you the answer by
   [specific time] rather than guess." Do not speculate. See
   blacklist.md: incidents have strict rules even pre-postmortem.

Do NOT use:
  - "Network issue" / "Zoom issue" to the client — both are cheap
    dodges and every client has heard them
  - Any specific technical cause you haven't verified
  - "This has never happened before" — it just happened, that
    claim is already dead
  - A long apology email. 3 sentences is better than 10.
  - Scheduling a re-demo within the week without confirming
    environment fix (double-disaster risk)
```

---

## Why three messages

**Priya first (Moment 2):**
- She's your teammate, needed in the loop before the client does
- Her credibility is also on the line; she deserves candor about "we don't know yet"
- She can sanity-check the client message before you send it

**Client message:**
- Must go out within 24h, but within 30 min of call end is ideal — shows you're on it
- "Environmental" is the safest category label when you don't know — assumes it's either a config/env issue or infrastructure, both of which leave the product unblemished
- Commit to a *recording*, not a re-demo, as the first follow-up. Recordings are under your control; live re-demos aren't
- Leave the re-demo as their option to request, not your promise to deliver

**CEO prep notes:**
- These are for *you*, not a message
- The structure (known / unknown / commit / won't-commit) is the skeleton of what to say in the debrief
- The discipline of writing "won't commit to yet" prevents you from over-promising under CEO pressure

---

## The "environmental" wiggle

"Environmental issue" is a carefully chosen phrase. It's vague enough to be true in most real demo failures (config, version mismatch, test data drift), specific enough to signal "this is not a product-level bug." But it has to actually be true when you finally find root cause. If it turns out to be a product bug that would affect real customers, the client message needs a correction.

**The honest rule:** Use "environmental" as a *hypothesis* in the first message with the acknowledgment that it's being investigated. If the hypothesis proves wrong, correct in writing. This is safer than being specific-and-wrong.

---

## The CEO debrief itself

Not strictly an excuse — but the skill should remind the user: the CEO debrief is not the place for polished excuses. It's the place to demonstrate that you know what you know, know what you don't, and have a plan. The prep notes above turn straight into spoken form:

> "Here's what I know: [facts]. Here's what I don't know yet: [unknowns]. Here's what I'll commit to today: [actions]. Root cause I'll send you in writing by [time]."

CEOs read calm + structured as "this is under control" — which is what they need to be able to tell the client's CEO.
