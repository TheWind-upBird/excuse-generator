# Example 02 — Deploy incident, VP pinging you during

## User input

> We just rolled a deploy and error rate spiked from 0.1% to 3%. The VP of Engineering just DM'd me "what's going on?" The team is rolling back right now. I don't know root cause yet. What do I tell him?

---

## Skill's routing

- **Scenario:** `deploy-incident` — Phase 1 (during the incident, live)
- **Audience:** Exec (VP)
- **Phase caveat:** Phase 1 communication rules apply — no speculation on cause in writing
- **Style pick:** `corporate + humble` — brief, no jargon, no uninvestigated claims

---

## Output

```
Scenario: deploy-incident (phase 1, during)
Audience: Exec (VP of Engineering)
Style:    corporate + humble, minimal words

Primary line:
  "Aware. Error rate spiked to 3% post-deploy. Rollback in progress.
   Expected stable in ~5 min. I'll ping you once green and again with
   root cause once we have it."

Backup lines:
  - (if he asks follow-up) "No customer data impact identified so far;
    confirming as logs settle. Next update: [time]."
  - (if he asks for a cause) "Don't want to speculate in writing
    before we have it. Team is on logs now, will have cause in
    the postmortem."

Ratings:
  Believability:  ⭐⭐⭐⭐⭐   (just facts + next step)
  Backfire Risk:  🔥           (nothing to walk back)
  Audience Fit:   ✅           (exec gets what they want: you know, it's handled, next update)

If he pushes back ("but what caused it?"):
  "Don't want to guess before we look at logs. I'll come back with a
   real answer in [specific time] rather than a maybe now."

Do NOT use:
  - Technical hypothesis in writing at this phase (even if you have a strong guess).
    VP screenshots or forwards your message, and if you're wrong,
    it lives on.
  - "No customer impact" unless you've actually checked. See blacklist.
  - Jargon. VP is not asking for your analysis; he's asking if you
    have it under control.
  - Long message. 3 lines is the budget for exec during incident.
```

---

## Why this shape

**Exec during incident wants three things, in order:**
1. You know (acknowledgment)
2. It's being handled (action)
3. When they'll know more (next step)

Everything else is noise.

**Why NOT speculate on cause:**
Phase 1 speculation in writing is one of the fastest credibility-killers in incident response. If you say "looks like a connection pool issue" to a VP and it turns out to be a config bug, you spent trust for no reason. Postmortem is the place for cause.

**Why "no customer data impact identified so far":**
- Hedged honestly ("identified so far" means "still checking")
- Doesn't promise what you haven't verified
- Gives VP something to say to *their* stakeholders

Contrast with the forbidden version: *"No customer data was affected"* — that's a statement of fact you haven't verified. Big 🔥🔥🔥🔥🔥 per [blacklist.md](../../blacklist.md).

**Why short:**
Your VP probably has 40 unread Slacks. Three lines with hard facts read as "engineer has it under control." Six paragraphs of technical detail read as panic.

---

## The bad version (what most people do)

Wrong version the skill would NOT generate:

> "Hey! So sorry about this, we're seeing a spike, looks like it might be the new connection pool we rolled out, we think maybe it's related to the timeout config but we're still investigating, we're rolling back now, this shouldn't affect customer data but we're checking, will update as soon as we know more!"

**Why it's bad:**
- Apologies (VP doesn't need you to be sorry, he needs it fixed)
- Speculation in writing (connection pool / timeout config)
- Unverified impact claim ("shouldn't affect customer data")
- Eight commas of unstructured panic

The skill's version is half the length and triples the clarity.
