# Usage / 使用指南

## Quick start / 快速开始

After installing the skill (see repo README), just describe your situation in plain language to Claude Code. The skill auto-invokes on trigger phrases.

安装完成后（见仓库 README），用自然语言描述处境就行。skill 会自动触发。

**English examples:**
```
> I told my PM the feature would be done Thursday. It's Wednesday 
  and I'm 30% through. Help.

> Reviewer keeps asking me to change this to async — I picked sync 
  for a reason. How do I push back without sounding like a jerk?

> Demo crashed in front of a client. Need to write a follow-up.
```

**中文示例：**
```
> 跟 PM 说周四交，现在周三，只做了 30%。

> Reviewer 非要我改成异步，我有理由用同步。怎么反驳不显得不好相处？

> demo 在客户面前挂了，要写跟进。
```

---

## Invocation modes / 调用方式

### Mode 1: Automatic / 自动触发

Just describe the situation. The skill detects keywords and invokes.

**Trigger phrases (EN):**
- "stuck on a bug"
- "missed a deadline"
- "need an excuse"
- "how do I explain"
- "PM is going to ask"
- "demo went bad"
- "reviewer is being pedantic"
- "behind schedule"

**触发关键词（中）：**
- "卡住了"、"修不动"
- "延期"、"赶不上"
- "借口"、"怎么解释"
- "PM 要问"
- "demo 挂了"
- "review 被怼"
- "进度落后"

### Mode 2: Explicit / 显式调用

If the skill doesn't auto-invoke, or you want to force it:

```
> use excuse-generator to help me draft a message to my PM about...

> 用 excuse-generator 帮我写一条给 PM 的消息，关于...
```

### Mode 3: Reference lookup / 查阅模式

Ask about specific pieces:

```
> show me the blacklist from excuse-generator
> 从 excuse-generator 里给我看一下禁用借口清单

> what's the difference between 'humble' and 'corporate' style?
> humble 风格和 corporate 风格有什么区别？
```

---

## Output interpretation / 读懂输出

Every response follows this structure:

```
Scenario:  [which of 10 trainwreck types]
Audience:  [who the message is for]
Style:     [voice being used]

Primary line:
  [the main thing to send]

Backup lines:
  - [alternative framings]

Ratings:
  Believability:  ⭐⭐⭐⭐☆
  Backfire Risk:  🔥🔥☆☆☆
  Audience Fit:   ✅

If they push back:
  [what to say when the first line doesn't land]

Do NOT use:
  [phrases or framings to avoid in this context]
```

### Reading the ratings / 看懂评分

**Believability ⭐–⭐⭐⭐⭐⭐:** Will the audience accept this on first read?
- ⭐⭐⭐⭐⭐ = specific, with receipts
- ⭐⭐⭐ = neutral, no red flags
- ⭐ = audience sees through it

**Backfire Risk 🔥–🔥🔥🔥🔥🔥:** If the truth surfaces later, how bad does this look?
- 🔥 = no real downside
- 🔥🔥🔥 = credibility hit
- 🔥🔥🔥🔥🔥 = firing/legal exposure (skill will refuse)

**Audience Fit ✅ / ⚠️ / ❌:** Is the style right for this listener?
- ✅ = lands
- ⚠️ = works but suboptimal
- ❌ = wrong register, will bomb

Full details in [ratings.md](../ratings.md).

---

## Giving better input / 让输出更准

The skill asks for specifics when input is vague. You can proactively include:

**Always helpful:**
- Who the audience is (role + name if relevant)
- How many prior updates / rounds this is
- Whether you have receipts (links, docs, prior decisions)
- Time pressure (standup in 20 min vs meeting tomorrow)
- Stakes (private chat vs public channel vs written record)

**经常有用：**
- 对象是谁（角色 + 名字）
- 这是第几次沟通
- 你有没有证据链接
- 时间压力
- 渠道（私聊 vs 公开群 vs 书面记录）

**Sparse input example:**
> "Help me explain why this is late"

**Rich input example:**
> "This is my 3rd missed estimate this quarter. 1:1 with my manager 
  Elena tomorrow morning. No specific blocker excuse — I just 
  underestimated three times. Help me structure the conversation."

The second one gets a much better output.

---

## Controlling style / 控制风格

If you want a specific voice:

```
> give me a humble version and a technical version side by side
> 给我 humble 版和技术派版的对比

> go heavier on corporate — this is going to the CEO
> 西装革履一点，是要给 CEO 看的

> give me something more casual — this is peer chat
> 更随意一点，是跟同事闲聊
```

---

## Language handling / 语言处理

**Default behavior:**
- Input in English → output in English
- Input in Chinese → output in Chinese
- Mixed input → skill asks which language the *delivery* should be in

**Delivery vs conversation language:**

Sometimes you want to chat in Chinese but send the line in English:

```
> 帮我写一条给美国 PM 的消息，我用英文发，但你用中文跟我解释
```

The skill handles this split naturally — it will produce the English line plus Chinese explanation.

---

## Combining with other skills / 和其他 skill 配合

`excuse-generator` plays well with:

- **`dev-comms-copilot`** (later in the series, if you want the full communication-package treatment with action plans)
- **Postmortem templates** — for phase 3 incident docs, use a dedicated postmortem skill, not this one
- **Meeting-prep skills** — for prepping the 1:1 where you'll deliver the message

This skill is specifically about the *line* or *short message*. Long docs (ADRs, postmortems, design docs) are not what it's for.

---

## When to not invoke it / 什么时候不要用

The skill will refuse or warn in these cases — but you should also self-check:

- Security incidents with user impact → go to incident response / legal
- Anything involving customer money or safety → compliance first
- Interview feedback about specific people → don't use excuses here
- Postmortem root-cause sections → use a postmortem tool
- Actually-good-news messages → you don't need this skill

See [ethics.md](ethics.md) for the full rulebook.

---

## Troubleshooting / 常见问题

**Q: The skill gave me a line that got caught / didn't work. What happened?**

A: Check:
- Did you provide full context (audience, stakes, prior rounds)?
- Was the Backfire Risk rating 🔥🔥🔥 or higher? Those are flagged-risky for a reason.
- Did the output include a "If they push back" plan that you didn't use?

**Q: The skill refuses to help with my situation. Why?**

A: Check [ethics.md](ethics.md) and [blacklist.md](../blacklist.md). Refusals happen when:
- The situation is on the hard blacklist
- The requested framing would cross into lying / misleading
- The domain (safety, compliance, user trust) has non-negotiable rules

**Q: The skill keeps asking me follow-up questions instead of just giving an answer.**

A: That's by design. Specificity of input → specificity of output. "I need an excuse for being late" with no context will always produce a low-quality answer. The skill asks to ensure the output is actually useful.

**Q: Output seems too rigid / templated.**

A: Ask for a less-formatted version:
```
> give me just the line, skip the ratings and format
> 只给我那句话，评分格式都省了
```

**Q: I want to extend the skill with my team's specific context.**

A: Fork the repo, add a `team/` folder, reference it in the SKILL.md. Contributions of new scenarios / arsenal entries are welcome (see repo README).
