# Scenario: Leaving / handoff / departure awkwardness / 离职交接

**Situation:** You're leaving a role (or team, or company). There's work in flight you didn't finish. There are things only you know. There are explanations you owe. You want to exit cleanly without either over-apologizing or under-delivering.

**处境：** 要离职（或转组、离开公司）。还有没做完的事。还有只有你懂的东西。有话要交代。希望干净离开，既不过度道歉，也不敷衍了事。

---

## Trigger phrases

- "last week at the company"
- "transitioning off this role"
- "handing off my projects to [person]"
- "离职交接"、"转组交接"、"离职前要交代"

---

## The core principle

**Your handoff is the last impression you leave.** It is disproportionately influential on:
- References future employers may call for
- Whether former colleagues recommend you to others
- How the team talks about you next week when a bug appears in something you wrote

The 2 hours spent on a clean handoff has a larger effect on your 5-year career than most 2-hour blocks do. Treat it accordingly.

**你的交接是你最后的印象。** 它对以下事情影响超大：
- 未来 employer 可能找谁 reference
- 前同事会不会推荐你给别人
- 下周你写的东西出 bug 时团队会怎么说你

交接花的 2 小时，对你 5 年职业的影响比大部分 2 小时大。

---

## The handoff artifact checklist

Before any departure, produce these in writing:

### 1. "State of my projects" doc

For each project you own:
- Where it is (link to main PR / doc / board)
- What "done" looks like
- What's blocked, by what, and who to nudge
- Specific hazards: "the migration has to happen before the flag flip"
- Your recommended owner + why them

### 2. Tribal knowledge brain-dump

The stuff only you know. Not in any doc.
- Why [weird decision] was made in [subsystem]
- Which tests are actually flaky vs actually finding bugs
- Which customer is fragile about which thing
- Which external vendor's support is unhelpful for what

Write this. All of it. It's the single highest-value thing you can leave.

### 3. Contact sheet for your successor

- For [X] question, ask @alice
- For [Y] historical context, @bob was here when we built it
- For [Z] outside-team thing, the @external-team channel

### 4. Open issues you were going to fix but won't

Be honest about these. Don't let someone inherit a surprise.

### 5. Pending PRs / reviews you had out

Close or transfer them explicitly. Don't leave them to rot.

---

## Primary lines by audience

### → Your direct manager (private chat)

**EN:**
> "I'm going to put together a 1-pager on the state of [project] and send it by [day]. I've also been thinking about who should take it — my read is [person X] because [reason]. Happy to talk through if you want a different view."

**ZH：**
> "我准备整理一份 [项目] 的现状文档，[日期] 发你。也想过接手人 —— 我倾向 [X]，因为 [原因]。如果你有别的想法我再调整。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Why it works:** Shows ownership of the transition. Doesn't ask manager to figure it out. Invites their input without requiring it.

---

### → Your successor (the person taking your work)

**EN:**
> "I've put together [link to handoff doc]. Big picture: [2 sentences on where it is]. Biggest thing I'd flag: [non-obvious hazard]. Happy to do a 30-min walkthrough any time this week — book it whenever works."

**ZH：**
> "我整理了一份交接文档 [链接]。大局：[两句话]。最想提醒你的：[不明显的坑]。这周随时可以 30 分钟过一遍，方便你来约时间。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Rule:** Offer the walkthrough, don't demand it. Your successor might already feel overwhelmed inheriting your stuff.

---

### → Broader team (departure announcement)

**EN:**
> "Wanted to share — [date] is my last day at [team/company]. [One line about what's next, optional.] [Successor] is picking up [project]; I've documented the state at [link]. Thanks for [something specific — not generic]."

**ZH：**
> "跟大家同步 —— [日期] 是我在 [团队/公司] 的最后一天。[下一步，可选。] [某人] 接手 [项目]，现状在 [链接]。感谢 [具体某件事 —— 不要泛泛]。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Rule for the "thanks":** specific > generic. "Thanks for the year of work on migration together" lands. "Thanks for the great time" doesn't.

---

### → If something you built is broken and you don't have time to fix

**EN:**
> "Before I go — flagging: [bug/issue/technical-debt thing]. I didn't get to fix this, and I want you to know about it rather than inherit a surprise. Here's what I know: [diagnosis]. Here's my best guess at fix complexity: [estimate]. I can stay online for [X more days] to help troubleshoot if you hit it."

**ZH：**
> "走之前说一下：[bug / 技术债]。没修掉，想让你们知道，不要莫名其妙被惊吓。我知道的：[诊断]。估计修复复杂度：[估值]。我还可以在 [几天] 之内邮件 / Slack 响应，如果你们碰到。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Why:** Showing the problem and offering limited future availability is generous. It's also protective — if the bug causes an incident 3 weeks later, the team's memory is "they warned us" not "they left us with this."

---

### → When asked for an honest opinion about something (exit interview, coffee chat)

If former colleagues ask why you're leaving, or what should change:

**EN:**
> "I'll give you the short, honest version: [one specific thing]. Not dressing it up, not exaggerating. I still think [positive]. If this is actionable for you, happy to go deeper."

**ZH：**
> "短的、诚实的版本：[一件具体的事]。不粉饰也不放大。[积极的一点] 还是我觉得好的。如果你想深入聊，我可以细说。"

**Ratings:** ⭐⭐⭐⭐ · 🔥🔥 (honesty has some risk in specific relationships) · ✅

**Rules:**
- Give one specific thing, not five.
- Don't trash the company / team / manager publicly — even if correct, it's career-negative.
- Private honest > public polished.

---

## What NOT to do

### ❌ The "burn the bridge" departure

- Posting a departure note with pointed critique
- Airing grievances in the company all-hands
- Blaming specific people in the exit interview

Even if you're 100% right, the small satisfaction costs you reference calls, referrals, and industry reputation for years.

### ❌ The "vanish" departure

- Not documenting anything
- Ghosting Slack the day you leave
- Leaving PRs unreviewed

Successor inherits chaos. Team's memory: "they left us in a bad place."

### ❌ The "over-apologize" departure

- Profuse apologies for leaving
- Explaining repeatedly that it wasn't personal
- Asking if people are mad

You don't owe apology for leaving a role. Professional, clean, thoughtful. That's enough.

### ❌ Promising to "stay in touch" when you won't

- Don't promise to help "anytime" if you won't
- Don't promise group lunches that won't happen
- Don't promise to stay on Slack as a volunteer

Be honest: "I'll respond for 2 weeks post-departure for emergencies, after that I'll probably be focused on the new role — but we can still grab coffee." Specific > vague promises you'll break.

---

## Chinese workplace specifics / 中文职场特殊点

### 人情债的处理

中文职场交接里人情债的处理微妙。几个建议：

- 向带过你的 mentor / 老板 发一条 1-on-1 私信（不是群公告），具体说感谢的是什么帮助过你的事情。不要泛泛。
- 对同级朋友：不用太隆重，一起吃顿饭或加个私人微信就好。
- 对接手你工作的人：公开层面简短，私人层面给详细的 doc + 一次面对面（或视频）walkthrough。

### 离职原因的公开版本

中文语境下，公开离职原因通常选择"个人发展"、"家庭原因"、"换方向" 这类中性说辞。不需要说实话。但：

- 跟你真正在乎的同事私下可以更诚实
- 跟你带过的 mentor 可以更具体
- 跟 HR 说的版本会进档案 —— 不要骂公司
- 跟下任 employer 面试说的版本 —— 不要骂现任公司，只说新机会更匹配

---

## The "last week anti-patterns" / 最后一周反模式

Things engineers do in their last week that create drag for everyone:

- **Writing entirely new code in the last 3 days.** Unless critical, don't. Let successor own fresh code.
- **Starting a refactor "to clean up for [successor]"** — they didn't ask for your refactor; they asked for state-as-is + docs.
- **Scheduling too many "goodbye 1:1s"** — one group thing + a few targeted 1:1s > 30 individual coffees.
- **Making too many decisions about future direction.** Those belong to who's staying.
- **Accessing systems you won't need after leaving.** IT / security notices.

---

## Do NOT use / 禁用

- ❌ "Sorry I didn't finish X" repeated multiple times (one acknowledgment is enough)
- ❌ Making a decision about something that affects the team's next year on your last day
- ❌ Bad-mouthing the team / company / manager — ever, anywhere
- ❌ Leaving critical credentials / tokens only in your personal Notion
- ❌ Walking away from broken things without flagging them
- ❌ Promising more post-departure help than you'll deliver

- ❌ 多次道歉"没做完 X"（一次就够）
- ❌ 最后一天决定影响团队下一年的事
- ❌ 任何地方骂公司/团队/老板
- ❌ 关键凭证只在你个人 Notion 里
- ❌ 挂着的问题不说就走
- ❌ 承诺离职后帮的忙超过你实际会做的
