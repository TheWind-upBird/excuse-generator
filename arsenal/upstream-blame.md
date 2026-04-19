# Arsenal: Upstream Blame / 甩给上游

When the cause of your problem is something you depend on, not something you wrote. This is the most powerful and most dangerous excuse family — powerful because it's often true, dangerous because when it's false it's instantly caught.

问题的真实成因是你依赖的东西，不是你写的东西。这是最强也最险的一类借口 —— 强在经常真实，险在一旦假就当场被拆。

---

## The non-negotiable rule / 铁律

**Never deflect to upstream without a receipt.**

A receipt is one of:
- An upstream issue / bug report URL
- A changelog entry showing their change
- Reproduction steps that pass against your code with the upstream replaced
- Logs / traces clearly showing the upstream as the cause
- A sister-team's acknowledgment in writing

If you don't have any of these, downgrade to `humble` style. You can say "I *think* it's upstream, checking now" — but never "it's upstream" as a closed statement.

**回执要求：** 上游 issue 链接、changelog、可复现的对照实验、日志证据、或对方团队的书面确认。没有之一 —— 改用 humble 风格，说"怀疑是上游，在查"，不要说"就是上游的锅"。

---

## Upstream tiers / 上游分级

Different "upstreams" carry different weights:

| Tier | Example | Believability ceiling | Notes |
|---|---|---|---|
| **External open-source lib** | `requests`, `axios`, `tokio` | ⭐⭐⭐⭐⭐ with link | Safe, well-understood |
| **External commercial vendor** | Stripe, Twilio, AWS | ⭐⭐⭐⭐ | Vendors push back if wrong |
| **Another company's team** | Our partner's API | ⭐⭐⭐⭐ | Often true, blame lands socially |
| **Sister team in your org** | The platform team | ⭐⭐⭐ | Inter-team politics |
| **Same team, different person** | Your co-worker's service | ⭐⭐ · 🔥🔥🔥🔥 | Usually reads as backstabbing |
| **"Upstream" == your own past code** | Your library last week | ⭐ · 🔥🔥🔥🔥🔥 | Don't |

---

## Ready-to-use lines by tier

### Tier 1: External open-source library

**EN:**
- *"This is a known regression in [library] v[X.Y] — there's an open issue at [URL], fix is expected in v[X.Y+1]."*
- *"We hit [library]'s default [timeout/retry/buffer-size] which doesn't match our traffic profile — patching the config."*
- *"[Library]'s behavior on [edge case] changed between versions; docs haven't been updated yet."*

**ZH：**
- *"[库] v[X.Y] 的已知回归，issue 在 [URL]，v[X.Y+1] 会修。"*
- *"[库] 默认的 [超时/重试/buffer] 和我们流量特征不匹配，在改配置。"*
- *"[库] 版本间对 [边界情况] 的行为变了，文档还没更新。"*

**Believability:** ⭐⭐⭐⭐⭐ with link, ⭐⭐ without. **Backfire:** 🔥 with link, 🔥🔥🔥🔥 without.

---

### Tier 2: Commercial vendor

**EN:**
- *"[Vendor] had an incident at [time] — their status page shows [incident-id]. Our impact is knock-on."*
- *"[Vendor]'s rate limit on [endpoint] is more aggressive than documented."*
- *"Their new [feature] changed the response schema without a major version bump."*

**ZH：**
- *"[供应商] 在 [时间] 有事故，他们的 status page 显示 [事故编号]。我们这边是被牵连。"*
- *"[供应商] 的 [接口] 限流比文档里写的严。"*
- *"他们新 [功能] 改了返回结构但没升主版本。"*

**Rule:** Cite the status page or a support ticket number. Vendors' PR teams sometimes read Slack channels via integrations.

**Believability:** ⭐⭐⭐⭐ with ticket/status. **Backfire:** 🔥🔥 (vendors do push back; don't invent)

---

### Tier 3: Sister team (another team in your org)

This is political territory. Use with care.

**EN:**
- *"Looks like [team]'s [service] is returning [X] on [path]. Filed a ticket with them — [link]. Pairing with [their on-call] now."*
- *"We're waiting on [team] to ship [prerequisite]. Current ETA from them is [date]."*

**ZH：**
- *"看起来是 [团队] 的 [服务] 在 [路径] 上返回 [X]。已经给他们提了 ticket（[链接]），正在和他们的 oncall 对。"*
- *"在等 [团队] 先出 [前置]。他们目前给的 ETA 是 [日期]。"*

**Rule:** Name the team, not the individual. Tag their team channel, not a named person. Saying *"Bob's code is broken"* is permanent reputation damage for you, not Bob.

**Believability:** ⭐⭐⭐⭐ with ticket. **Backfire:** 🔥🔥 (the team will see this) / 🔥🔥🔥🔥 if you blame an individual

---

### Tier 4: Your own teammate

**Don't.**

If there's a real issue with a teammate's code, deal with it in DM or review, not in a broader channel as an "upstream issue."

**如果非要说：**
- *"There's an interaction between my [X] and the [shared component]. @teammate and I are debugging it together."*
- *"Digging into [shared component] — pairing with [teammate] to untangle."*

Frame as joint debugging, not assignment of blame.

---

## When upstream is not actually upstream / 其实不是上游的锅

Check yourself before you deflect. Red flags that you're about to misuse this excuse:

- You haven't actually verified the upstream behavior
- "Upstream issue" is based on vibes from a stack trace
- You haven't tried the obvious test (downgrading, running on known-good version, swapping the dependency)
- The "upstream" hasn't changed recently but your code has
- You're in a group channel and it's convenient for this to not be your fault

If any of these apply, switch to `humble + investigating`:

**EN:** *"I'm not sure yet whether this is in our code or the [library] — investigating."*
**ZH：** *"还不确定是我们代码还是 [库] 的问题，正在查。"*

This is infinitely safer.

---

## Upstream excuses by sub-situation

### Performance blamed on upstream

- *"70% of tail latency is in [downstream service] — they're the bottleneck."* → Show the flamegraph.
- *"Our latency tracks their release schedule."* → Show the correlation.

### Correctness blamed on upstream

- *"Library A and library B have incompatible assumptions about [thing]."* → Show where.
- *"Their event schema doesn't fire [X] in our use case."* → Point to their docs.

### Availability blamed on upstream

- *"[Service] had [N] minutes of downtime during our window."* → Status page.
- *"Their p99 blew up yesterday — ours followed."* → Their metrics + yours overlaid.

---

## Escalation paths / 被追问升级

### They ask: "Have you filed an issue?"

Yes: paste the link.
No, but you should: *"Filing it now — will paste the link in a minute."* Then actually file it.
No, and you won't: switch to humble. You don't have enough to deflect.

### They ask: "How long until upstream fixes it?"

Be honest about the uncertainty:

**EN:** *"Open-source, so unclear — could be weeks. I'm going to add a workaround on our side in parallel."*
**ZH：** *"开源项目，不确定 —— 可能要几周。我这边并行加一个 workaround。"*

**Rule:** Never promise *their* timeline. You don't control them. Always pair "waiting on upstream" with "our workaround in parallel."

### They ask: "Can we switch to a different [library/vendor]?"

Scope honestly:

**EN:** *"Switching would be [estimate]. Current workaround is cheaper. Full switch makes sense if [criterion], not yet."*
**ZH：** *"换掉大概要 [估值] 的工作量。workaround 更便宜。要切完整替换，得满足 [标准]，现在还不够。"*

---

## Phrases that poison upstream blame / 让上游甩锅变味的话

Avoid these, they turn a legit upstream issue into reputation damage:

- *"We shouldn't have picked this library in the first place."* (rewriting history)
- *"I told [person] this was going to happen."* (I-told-you-so)
- *"Their engineering is incompetent."* (personal; don't)
- *"Vendor support is useless."* (don't say in writing)
- *"[Team]'s stuff is always broken."* (reputation-poisoning)

中文版：
- *"当初就不该选这个库"* (改写历史)
- *"我早说过会出问题"* (马后炮)
- *"他们工程水平不行"* (人身攻击)
- *"[供应商] support 废物"* (别写下来)
- *"[团队] 的东西一直挂"* (严重破坏口碑)
