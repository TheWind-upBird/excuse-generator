# Scenario: Deploy / Production incident / 线上事故

**Situation:** Something broke in prod. Users or metrics or stakeholders noticed. You need to communicate during and after.

**处境：** 线上挂了，用户、监控或老板看到了，事中事后都得说话。

**⚠️ Special rules apply:** See [blacklist.md](../blacklist.md) for incident-specific restrictions. Lying during or about incidents is how careers end.

---

## The three phases / 三个阶段

Incident communication has three distinct phases, each needing a different tone:

事故沟通分三段，每段话术不同：

| Phase | Timing | Goal |
|---|---|---|
| **1. During** | While it's on fire | Status updates — what's broken, what you're doing |
| **2. Right after** | Minutes to hours after recovery | Initial summary — what happened, confirmed scope |
| **3. Postmortem** | 24–72h later | Root cause, blameless write-up |

**Skill mode:** If the user hasn't told you which phase, ask. Lines appropriate for phase 1 are fatal in phase 3.

---

## Phase 1: During the incident / 事中

### Primary line — internal channel update (every 15–30 min)

**EN:**
> "[HH:MM] Incident ongoing. Impact: [users / requests / feature]. Current working theory: [hypothesis]. Actions in progress: [rollback / scale / patch]. Next update in 20 min."

**ZH：**
> "[时:分] 事故仍在处理。影响：[用户/请求/功能]。当前假设：[假设]。正在执行：[回滚/扩容/打补丁]。20 分钟后下一次更新。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rules:**
- Frequency matters more than content. Empty-ish updates every 20 min > long update after 2 hours of silence.
- No jargon during phase 1. Exec channels are watching.
- Never speculate on cause in writing during phase 1. You'll be quoted.

---

### → Exec quick-ping during incident

**EN:**
> "Aware of [issue]. [Team] is on it. Est. resolution [N] min. I'll ping when resolved."

**ZH：**
> "已知情 [事故]。[团队] 在处理。预计 [N] 分钟恢复。恢复后同步。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** If an exec is pinging you during an incident, they want to know (a) you know (b) it's being handled. That's it. Do not try to explain.

---

### → Customer / user-facing status page

**EN:**
> "We are investigating elevated error rates for [feature]. Updates at [status URL]. Posted: [HH:MM UTC]."

**ZH：**
> "正在调查 [功能] 错误率上升问题。更新见 [状态页]。发布时间：[时:分 UTC]。"

**Hard rule:** Only say what you *know*. Don't say "resolved" until you have confirmed. Don't minimize ("brief delay" when it's actual errors). See [blacklist.md](../blacklist.md).

---

## Phase 2: Right after recovery / 事后即刻

### Primary line — internal summary

**EN:**
> "Incident resolved at [HH:MM]. Impact: [X% of users / Y requests / Z duration]. Mitigation: [what actually worked]. Root cause still being confirmed — postmortem will ship within [48h]."

**ZH：**
> "事故已于 [时:分] 恢复。影响：[用户 X% / 请求数 Y / 持续 Z]。缓解措施：[实际起作用的]。根因待确认，事后分析 [48 小时] 内发出。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rules:**
- Don't name a root cause yet. You haven't verified.
- Impact numbers must be sourced. Don't estimate in writing.
- Commit to a postmortem timeline. Then hit it.

---

### → Customer-facing resolution

**EN:**
> "The issue affecting [feature] from [HH:MM]–[HH:MM] UTC has been resolved. A post-incident summary will be published at [URL] within [48h]."

**ZH：**
> "[时:分]–[时:分] UTC 期间影响 [功能] 的问题已恢复。事后分析将在 [48 小时] 内发布于 [URL]。"

---

## Phase 3: Postmortem / 事后分析

**⚠️ READ THIS CAREFULLY:** Postmortems have a strict excuse blacklist. This is not a negotiation.

### What MUST be true in your postmortem

- **Root cause is systemic, not personal.** "Engineer X pushed the bad commit" is not a root cause. "Deployment process allowed an untested commit to reach prod without a canary" is.
- **Timeline is factual.** Every timestamp verifiable in logs.
- **Impact numbers are measured.** Not estimated. Not rounded down.
- **Remediation items have owners and dates.**

### What's allowed in the "narrative" sections

You CAN use some reframing in the narrative parts:

- ✅ "The failure mode was not covered by our existing test suite" — neutral, true
- ✅ "Monitoring did not alert early enough on this class of failure" — honest systemic gap
- ✅ "The code path was rarely exercised and had not been audited recently" — explains without blaming

### What's forbidden

- ❌ "Human error" as root cause
- ❌ Blaming named individuals
- ❌ Minimizing impact ("small number of users" when you haven't measured)
- ❌ Blaming a team you haven't reviewed this with
- ❌ "Freak occurrence" for anything that has a reproducible cause

---

## If the incident was your fault / 如果确实是你导致的

This is where the skill stops generating excuses.

**Your play is straightforward and career-preserving:**

**EN:**
> "I was the one who pushed the change that caused this. I'm documenting the sequence honestly in the postmortem. I'd like to propose [specific safeguard] so this class of mistake is structurally harder next time."

**ZH：**
> "这个变更是我推上去的。我会在事后分析里如实记录时序。我想提议 [具体的流程改进]，让这类错误以后结构上就更难发生。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why:**
- Owning it publicly is nearly always the right move at senior companies with blameless-postmortem culture
- Proposing a safeguard turns you from the person who broke prod into the person who made prod safer
- Trying to hide, deflect, or minimize is how you turn a recoverable mistake into a career event

**If your company does not have a blameless culture:** This advice still holds in Slack. Private conversations with your manager might require more political caution — but in any written record, honesty is safest.

---

## When they push back / 被追问应对

**They ask:** "How did this get past review?"

**EN:**
> "The test suite didn't cover this case. I've added a regression test; the broader question of how to cover this class of bugs is in the postmortem action items."

**ZH：**
> "测试没覆盖到这种情况。我已经加了回归测试；这类问题怎么系统性覆盖，在事后分析的 action item 里。"

**They ask:** "Why did it take N minutes to detect?"

**EN:**
> "Our monitoring triggers on [X] but this failure manifested as [Y], which didn't cross the threshold until [time]. Remediation: adding alert on [Y]."

**ZH：**
> "监控是盯 [X] 的，但这次 failure 表现为 [Y]，[时间] 才越过阈值。补救：加 [Y] 的告警。"

---

## Do NOT use / 禁用

- ❌ Phase 1 jargon in Slack ("head-of-line blocking on HTTP/2 pool")
- ❌ Any speculation on cause during phase 1 in writing
- ❌ "No user impact" before you've checked logs
- ❌ "Human error" as postmortem root cause
- ❌ Minimizing impact numbers
- ❌ Blaming vendors / third parties without a case open with them
- ❌ Silence for more than 30 min during phase 1
