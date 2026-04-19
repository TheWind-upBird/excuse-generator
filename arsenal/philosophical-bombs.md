# Arsenal: Philosophical Bombs / 哲学炸弹

Convert a defect into a position. Frame a problem as an *inherent tradeoff* and you're no longer debating "is the code right?" — you're debating "which side of the known tradeoff did we pick?"

把缺陷变成立场。把问题框成"公认的取舍"，对方就不再在争对错，而是在争你选了哪一边。

**Hard cap: one bomb per conversation.** More than that = performing knowledge, not applying it.

---

## The five core

### 1. CAP theorem — distributed state

**EN:** *"CAP trade-off. We chose [AP / CP] for [reason]. The symptom is the cost of that choice."*
**ZH：** *"CAP 取舍。我们选了 [AP / CP]，原因是 [理由]。你看到的就是这个选择的代价。"*

⭐⭐⭐⭐ · 🔥🔥🔥 if invoked without partition. **Hard rule:** CAP only applies during partition. A senior will catch "but there's no partition here."

Safer variant: *"PACELC — no-partition case, this is the latency-vs-consistency tradeoff."*

### 2. Amdahl's law — parallelization pushback

**EN:** *"Amdahl — sequential portion is [X]%, perfect parallelization caps gains at [Y]%."*
**ZH：** *"阿姆达尔定律 —— 串行部分占 [X]%，完美并行上限 [Y]%。"*

⭐⭐⭐⭐⭐ with real numbers · 🔥 (hard to argue with math).

### 3. Conway's law — why the architecture mirrors the org chart

**EN:** *"Conway's law — the system reflects the team boundaries of when it was designed. Change either the system or the org."*

⭐⭐⭐⭐ · 🔥🔥 (invites "so let's re-org" which may be above your pay grade).

### 4. Little's law — throughput/queue math

**EN:** *"L = λW. Current L means we reduce λ or W; the math doesn't allow both to improve with this pool."*

⭐⭐⭐⭐⭐ · rarely wrong when correctly applied.

### 5. "Only two hard things in CS: cache invalidation and naming things."

Meme-tier. Use for tone more than argument.

---

## Reference bench — reach for when the moment fits

| Bomb | Use when… | Key phrase |
|---|---|---|
| **Fallacies of distributed computing** | Someone assumes the network is reliable / secure / cheap / homogeneous | *"Classic fallacy — we account for [assumption failing]."* |
| **Brewer's clarified CAP** | Showing you've read past the simple version | *"It's a spectrum, not binary; we degrade gracefully on partition."* |
| **End-to-end principle** | Pushing back on "move it into the transport layer" | *"Belongs in the application layer; moving it down creates more problems."* |
| **Hyrum's law** | Explaining why a "technically internal" change breaks users | *"Users depend on [observable behavior] we never promised."* |
| **Gall's law** | Arguing against a big-bang rewrite | *"Complex systems that work always evolve from simple ones that worked."* |
| **Leaky abstractions (Spolsky)** | Explaining why the "clean" API surface is leaking details | *"All non-trivial abstractions leak; this one's leaking [how]."* |
| **Goodhart's law** | Metric gaming outcomes | *"Once we optimized for [metric], it stopped measuring what we wanted."* |
| **No free lunch** | ML model tradeoff across distributions | *"Wins on our data cost us on the other."* |
| **Brooks's law** | "Just add more engineers" | *"Adding people at this stage slows us down, not up."* |
| **Parkinson's law** | "Give me another week" deferred indefinitely | *"Another week → we take another week, not ship earlier."* |
| **Chesterton's fence** | Explaining why you're *not* removing something that looks pointless | *"I don't know why this was added; finding the reason before removing."* |

**The bitter lesson** sits in an ML-only niche — don't drop in non-ML contexts, it reads as posturing. ⭐⭐⭐⭐ in ML chat, ⭐⭐ anywhere else.

---

## Warnings

- **Don't chain theorems.** Two bombs in a message = pompous.
- **Don't invoke CAP / Amdahl / Little without the prerequisite** (partition / serial fraction / specific queue). Sharp listeners check.
- **Concrete answer > theorem.** If you *can* say "the p99 is 340ms, 60% of which is DB," do that. Reach for the bomb only when the shape of the argument needs reframing.

## Cross-cultural note

English engineering culture uses these half-ironically. Direct Chinese translation can sound more pompous than intended. Prefer plain-language equivalents in ZH unless the audience enjoys the naming:

- EN *"Chesterton's fence"* → ZH *"这里肯定有我不知道的历史原因"* (same idea, less academic)
- EN *"Hyrum's law"* → ZH *"用户在依赖我们没承诺的行为"*

Name the principle only when naming it adds to the argument, not because you want credit for knowing it.
