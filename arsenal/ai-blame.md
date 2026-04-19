# Arsenal: AI Blame / 甩给 AI 代码

The newest category of engineering deflection — "the AI wrote it that way." Use cases span from genuine tool-produced issues to convenient scapegoating. This category is emerging quickly and has both real and dangerous forms.

最新的一类甩锅：**"AI 写的"**。场景从真的是工具生成的问题到图方便的甩锅都有。这类借口正在快速形成惯例，有合理的用法也有危险的用法。

---

## The underlying tension

AI coding assistants now write or suggest a meaningful portion of engineering output. This creates a new rhetorical category:

- "I didn't write that — the AI did"
- "I was using [assistant] and it suggested this"
- "Claude / Copilot / Cursor generated that pattern"

Sometimes true and useful. Sometimes a dodge. The skill's job is to help you use it accurately.

**Rule of ownership:** you are responsible for the code you commit. "The AI wrote it" is a context signal, not an exemption.

**归属规则：** 你 commit 的代码你负责。"AI 写的"是上下文信息，不是免责。

---

## Category A: Legitimate framings

### A.1 Explaining a non-obvious pattern

**EN:**
> "That pattern came from [assistant]'s suggestion. I accepted it because [reason], but open to changing if it reads oddly."

**ZH：**
> "那个写法是 [工具] 建议的。我接受是因为 [原因]，但如果读起来奇怪可以改。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**When to use:**
- You used an AI tool, accepted a suggestion, and a reviewer questions the pattern
- You genuinely considered the suggestion before committing
- You can defend why you accepted it (not "because the AI said so")

### A.2 Flagging AI-generated test coverage

**EN:**
> "Tests for this module were generated with [assistant] and then manually verified. Edge cases I specifically added: [list]. If you see gaps, flag them."

**ZH：**
> "这个模块的测试是用 [工具] 生成后我手动检查过的。我专门加的 edge case：[列]。如果你觉得哪里少了，指出来。"

**Ratings:** ⭐⭐⭐⭐ · 🔥 · ✅

**Why:** AI-generated tests can have gaps a human wouldn't have. Being transparent + listing what you manually added builds trust.

### A.3 Explaining a refactor's scope

**EN:**
> "I used [assistant] to fan the rename across the codebase. Reviewed each change manually. The diff is large because the rename touched [N] files, not because the logic changed."

**ZH：**
> "我用 [工具] 把 rename 扩散到全库。每一处都看过。diff 大是因为改名涉及 [N] 个文件，不是因为逻辑变了。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

---

## Category B: Gray-zone framings

### B.1 "The AI suggested a wrong pattern"

When an AI tool led you down a bad path.

**EN:**
> "The pattern in [commit] was an AI suggestion I should have caught on review. Fix: [explain]. My take on why I missed it: [honest reason]."

**ZH：**
> "[commit] 里那个写法是 AI 建议的，我 review 时应该发现。修复：[解释]。我反思为什么我没抓到：[诚实原因]。"

**Ratings:** ⭐⭐⭐⭐ · 🔥🔥 · ⚠️

**Rules:**
- Must own the commit. "AI wrote it" doesn't transfer ownership.
- Must explain your own review miss honestly.
- If you find yourself using this framing repeatedly, the underlying issue is your review process, not the tool.

### B.2 "I didn't realize the AI changed [X]"

When an AI's editing changed something you didn't notice.

**EN:**
> "The AI assistant refactored [X] along with my intended change; I should have caught that in the diff before committing. Reverting / keeping-with-justification / fixing now."

**ZH：**
> "AI 助手在我做主要改动的时候顺便改了 [X]，我 commit 前应该在 diff 里抓到的。现在 [回滚 / 保留并解释 / 修复]。"

**Ratings:** ⭐⭐⭐⭐ · 🔥🔥 · ✅

**Why care:** "I didn't notice" is honest but over-used of this is a red flag about your review discipline.

### B.3 "AI hallucinated an API / library"

When an AI suggested using something that doesn't actually exist.

**EN:**
> "Found that the suggested import doesn't exist in [library]. AI hallucination. Swapping for [real alternative]."

**ZH：**
> "发现建议的 import 在 [库] 里根本不存在，AI hallucination。换成 [真实的替代]。"

**Ratings:** ⭐⭐⭐⭐⭐ · 🔥 · ✅

**Why OK:** Hallucinated APIs are a real, well-known AI failure mode. Naming it accurately is honest. Engineers who can spot it are valuable.

---

## Category C: Don't-go-here framings

### C.1 "The AI wrote the bug"

**EN:** ❌ *"That bug's not my fault — the AI generated that line."*

**Why it's 🔥🔥🔥🔥:**
- You committed the line. It's yours.
- It sets a precedent that any bad code you wrote could be deflected to a tool.
- Experienced engineers and managers will read this as not owning your work.

**Replacement:** name the bug honestly, own the commit, fix it. No need to mention how the line originally came about unless the pattern itself is flawed.

### C.2 "The AI did the whole thing, I just reviewed"

**EN:** ❌ *"I didn't really write this feature — [assistant] did most of it, I just tweaked."*

**Why it's 🔥🔥🔥🔥:**
- Sounds like you're selling yourself short AND deflecting accountability
- Experienced managers hear: "this person doesn't understand the code they committed"
- In performance reviews, this framing minimizes your contribution

**Reality:** if you orchestrated, reviewed, and tested AI-assisted code, you're the author. "With AI tools, I implemented [feature]" is the honest framing that takes credit AND is accurate.

### C.3 "Cursor / Claude changed that, not me"

Real-time editing assistants sometimes refactor code as part of other edits. If you committed the result, you own it.

**EN:** ❌ *"Cursor auto-edited that line, I didn't mean to change it."*

**Replacement:** "That change slipped into my commit along with the intended fix — I didn't catch it on review. Reverting."

### C.4 "The AI is bad at this language"

**EN:** ❌ *"I was using Claude but it's not great at [Rust/Kotlin/whatever]."*

**Why it's 🔥🔥🔥:**
- AI-model capability is not a recognized engineering excuse
- Sounds like "I used the wrong tool" which is on you
- Reviewers who are better at the language will roll eyes

---

## The anti-pattern: "AI-washing" bad work

When "AI did it" gets used to minimize scrutiny of code that has actual problems. Warning signs that you're AI-washing:

- You mention AI when questioned, but not when praised
- You can't explain why a design decision is what it is, and fall back to "AI suggested it"
- Your commits are disproportionately AI-attributed in moments of criticism

**Rule:** if you can't defend the code without mentioning AI, don't commit it. Review it until you can.

**规则：** 如果不提 AI 你就没法为这段代码辩护，那就别 commit。review 到你能独立辩护为止。

---

## When the code review asks: "Did AI write this?"

A question becoming more common. How to answer:

### Yes, and I reviewed it

**EN:**
> "Yes — [assistant]-generated, then I reviewed and tested. The specific trade-offs I made: [1-2 things]."

### Yes, and I didn't review it carefully

**EN:**
> "Mostly [assistant], and I'll be honest — I could have reviewed more carefully. Happy to do another pass now."

### No, I wrote it

**EN:**
> "No, this one I wrote directly. I did cross-check patterns against [assistant] for [aspect], but the structure is mine."

Honesty wins every version of this question. Reviewers can tell when someone is pretending to have written AI-generated code, and vice versa.

---

## AI blame across styles / 不同风格里的 AI 归因

### In `technical` style

Acceptable to mention the AI tool's specific behavior if technically relevant. *"The generated code used [specific lib version] which is deprecated — swapping."*

### In `humble` style

Frame honestly: *"I accepted a pattern from [assistant] that didn't fit our conventions. Fixing."*

### In `deflective` style

**Generally doesn't work.** "The AI did it" is too new a framing for clean deflection. Reviewers push back fast.

### In `philosophical` style

Sometimes relevant: *"Interesting AI-assist failure mode — model inferred a pattern from broader training that doesn't match our codebase's specific constraint."*

### In `corporate` style

Keep AI out of exec-facing writeups unless directly relevant. Execs don't want to hear how the code was generated; they want to hear about the outcome.

### In `passive-aggressive` style

**Never blame AI to shift responsibility.** Looks terrible in writing.

---

## The honest template for AI-assisted code framing

Use this mental template when referencing AI in communication:

```
What the AI did:     [specific behavior / suggestion]
What I did:          [review, test, modify, reject, etc.]
Ownership:           [yours — always]
Context of why I
mention the AI:      [is it actually relevant here? or am I
                      just deflecting?]
```

If the last line comes back "deflecting," don't mention the AI.

---

## Chinese workplace specifics / 中文职场

国内对"AI 写的"这个借口的接受度正在快速形成，但目前还没有定型。几个观察：

- **资深工程师 / 架构师：** 多数对"AI 写的"当借口持怀疑态度。他们经历过外包、实习生、JSLint 等历代借口，一眼识破。
- **中等经验同事：** 接受度居中。真实用 AI 工具的人多，所以"AI 写的"作为描述是可信的；但作为脱责理由不被买账。
- **PM / 老板：** 很多人对 AI 工具细节不熟，反而更容易接受"AI 写的"作为解释。**但这是陷阱** —— 你给一个 PM 解释"AI 写错了"，传到 CTO 那里就变成"XX 连自己代码都不熟"。

安全用法：**只用作技术性描述，不用作责任转移**。

```
✓ 可以："这段是 Cursor 生成后我 review 过的，这里想保留是因为..."
✗ 不可以："这 bug 不怪我，AI 写的"
```

---

## Summary

| Usage | OK? | Why |
|---|---|---|
| Explaining a non-obvious pattern you accepted from AI | ✅ | Transparent, still own the commit |
| Flagging AI-generated test coverage with manual verify notes | ✅ | Honest about what was generated, what was human |
| Admitting a missed review of an AI suggestion | ⚠️ | OK once; pattern = discipline issue |
| "AI hallucinated an import" | ✅ | Real failure mode, fine to name |
| "The AI wrote the bug, not me" | ❌ | Never. You own commits. |
| Deflecting to AI when code is criticized | ❌ | Read as not-owning-work |
| Saying "AI did the whole thing" about your feature | ❌ | Minimizes yourself AND deflects |
| Using AI-assist as excuse for estimation miss | ❌ | Your estimate, your miss |
