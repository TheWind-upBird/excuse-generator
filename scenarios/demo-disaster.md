# Scenario: Demo disaster / demo 翻车

**Situation:** Demo day. The thing that worked yesterday doesn't work now. Execs are watching. A client is on the call. Your PM's face is visible in the gallery view.

**处境：** demo 当场翻车。昨天明明好的，现在不动。VP 在看。客户在线。PM 的脸在画廊视图里挂着。

---

## Trigger phrases

- "the demo broke in front of [audience]"
- "we showed the new feature and it crashed"
- "client demo went south"
- "demo 挂了"、"演示翻车"、"当着老板面挂了"

---

## The three moments / 三个时刻

Demo disaster communication has three distinct windows:

| Moment | Timing | Goal |
|---|---|---|
| **Live recovery** | In the room, live | Keep the meeting useful |
| **Immediate debrief** | Within 30 min | Set the narrative before rumors do |
| **Follow-up** | Next day | Show it's fixed, demonstrate rigor |

---

## Moment 1: Live recovery — in the meeting / 当场救场

### Primary line — humble + redirect

**EN:**
> "That's embarrassing — working yesterday, not today. Let me show the [backup path / screenshot / recorded flow] while I figure out what changed. The point I was going to make is [key message], which the flow illustrates when it works."

**ZH：**
> "挺尴尬的 —— 昨天还好的。我先用 [备选路径 / 截图 / 录好的视频] 展示一下，同时排查发生了什么。我想传递的信息是 [关键点]，那个功能正常时是这样体现的。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why it works:**
- Names the problem fast (denying is worse than acknowledging)
- Provides an alternative path so the meeting doesn't die
- Restates the *message*, which is what the audience was there for anyway

---

### → Client call specifically (corporate + recovery)

**EN:**
> "Apologies — a live environment glitch, not a product issue. I'll send you a recording of the flow within 24 hours and a written walkthrough of what we were going to show."

**ZH：**
> "抱歉 —— 这是演示环境的问题，不是产品本身的问题。我会在 24 小时内把完整流程的录屏和文字说明发给您。"

**Hard rule:** Only say "environment issue" if you have actual evidence it was environmental. Lying to a client is 🔥🔥🔥🔥🔥. See [blacklist.md](../blacklist.md).

---

### → Exec audience (corporate + brief)

**EN:**
> "Looks like a staging regression — won't affect the timeline. I'll debrief tomorrow with a root cause."

**ZH：**
> "看起来是 staging 回归，不影响时间线。明天带根因同步。"

**Rule:** Execs in a demo meeting want *short*. Don't try to fix it live — let the team do that off-screen.

---

## Moment 2: Immediate debrief (within 30 min) / 半小时内善后

Send a short internal message in whatever team channel or thread was watching:

**EN:**
> "Quick follow-up on the demo: [one-line cause if known / 'investigating cause' if not]. Flow works on [environment]; the broken one was [specific env]. Fix ETA: [time]. Will share a recording of the working flow so the message isn't lost."

**ZH：**
> "demo 的后续：[如果知道 —— 一句话原因 / 如果不知道 —— "正在查"]。流程在 [某环境] 是好的；挂的是 [具体环境]。修复预计：[时间]。会发一份正常流程的录屏，保证要点不丢。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Why:** Controlling the narrative in the next 30 minutes is worth more than controlling the actual incident. People in the meeting are Slacking each other right now; your message should land before rumors do.

---

## Moment 3: Next-day follow-up / 次日跟进

**EN:**
> "Circling back on yesterday's demo hiccup. Root cause: [one-line]. Remediation: [what you did]. The fix is live on [env]; [audience] can re-verify at [link]. Sorry again for the wasted minutes."

**ZH：**
> "昨天 demo 那个小插曲的跟进。根因：[一句话]。补救：[做了什么]。修复已上 [环境]；[对方] 可以在 [链接] 再验证。再次为浪费大家几分钟道歉。"

---

## Common demo failure causes — and how to frame each

### Cause: "It worked yesterday on my machine, not on the demo machine"

**Honest framing:** *"The environments diverged."*
**EN:** *"Caught a dependency-version skew between my dev box and the demo machine; pinning it for next time."*
**ZH：** *"我开发机和 demo 机的依赖版本不一致，已经 pin 住避免下次再来。"*

**Avoid:** "It works on my machine." See [lore.md](../lore.md).

---

### Cause: "Data changed since rehearsal"

**EN:** *"The demo relied on a specific data state that got modified overnight. I'll script a reset going forward."*
**ZH：** *"demo 依赖的一份特定数据状态过夜被改动了。以后会写个 reset 脚本保证状态一致。"*

---

### Cause: "Feature flag wasn't on in the env we demoed"

**EN:** *"Feature flag was off in [env]. Fixed. Adding a pre-demo checklist."*
**ZH：** *"feature flag 在 [环境] 是关的。已改。加了 demo 前的 checklist。"*

---

### Cause: "Network/auth issue during the meeting"

**EN:** *"Auth token expired mid-meeting — added a pre-demo auth refresh step."*
**ZH：** *"开会过程中 auth token 过期。加了 demo 前刷新 token 的步骤。"*

---

### Cause: "I demoed a path I hadn't actually tested end-to-end"

This one requires honesty.

**EN:** *"I realized I hadn't fully rehearsed the exact click-path — I showed it based on component-level testing. My bad; new rule: full end-to-end dry run before any demo."*

**ZH：** *"我承认没完整演练过真实的点击路径，只做了组件级测试就上了。我的锅；新规则：demo 前完整端到端走一遍。"*

**Why:** Execs and PMs respect engineers who take responsibility for prep hygiene. Trying to dress this up as an "environment issue" gets caught.

---

## When the audience was a client / 客户场合

Client demo disasters have longer shadows. Extra care needed:

1. **Do not blame the client's environment.** Even if true.
2. **Follow up in writing within 24 hours.** Not 48, not 72. 24.
3. **Send a working recording.** Don't ask them to reschedule to see the working version.
4. **Propose the fix is already in place.** If not, don't demo again until it is.

**Template:**

**EN:**
> "Following up on our demo on [date]. The issue we encountered during the call was [root cause in one line]. This has been resolved — see the attached recording of the full flow working as intended. We will do an environmental dry-run before our next live session. Apologies for the rough experience."

**ZH：**
> "[日期] 演示的跟进。当时遇到的问题原因是 [一句话根因]。已修复 —— 附件是完整流程的正常录屏。下次现场演示之前会先做环境预演。对当时体验不佳抱歉。"

---

## Do NOT use / 禁用

- ❌ Blame the AV equipment / Zoom / conference room setup (no one believes it)
- ❌ "The network is slow" unless it demonstrably is
- ❌ Blaming another engineer in the room for a state they controlled
- ❌ Promising a working live re-demo within a week without testing (double-disaster risk)
- ❌ Long apology emails — short + action speaks louder
- ❌ Going silent after the meeting, hoping it blows over

- ❌ 甩锅给会议室设备、Zoom、网络（没人会信）
- ❌ 没证据说"网慢"
- ❌ 当场甩锅给同事
- ❌ 约一周后再做现场 demo 却没测试（二次翻车风险极高）
- ❌ 又长又绵软的道歉信 —— 短 + 有动作才是正解
- ❌ 会后消失，指望这事过去
