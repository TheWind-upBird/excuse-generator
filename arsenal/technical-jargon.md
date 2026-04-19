# Arsenal: Technical Jargon / 术语弹药库

Terms you can name-drop to establish technical credibility — **if** you can defend them in 5 minutes of follow-up. Terms you should not touch unless you could write the Wikipedia page from memory.

可以用来"堆专业感"的术语 —— **前提是**你能撑 5 分钟追问。不会就别用，会被当场拆穿。

---

## How to use this file / 使用规则

1. **Only drop a term you could explain to a junior.** If a TL asks "so what's the actual mechanism here?" and you have to Google, you're done.
2. **Pair terms with observation.** *"We see head-of-line blocking"* is weaker than *"We see head-of-line blocking when pool utilization exceeds 80%, and traffic backs up until the slow request completes."*
3. **Never chain more than three terms in one sentence.** Three is the "trying too hard" threshold; over three, listeners disengage or get suspicious.

---

## Tier 1: Safe to use / 安全术语 (most engineers know these)

These are commonly understood. Low risk of "what does that mean?" from peers.

### Concurrency / 并发

- **Race condition** — multiple concurrent accesses with unintended ordering
- **Deadlock** — two resources each held while waiting for the other
- **Livelock** — two processes reacting to each other, no progress
- **Starvation** — one path never scheduled
- **Mutex / lock contention** — threads waiting for a lock
- **Thread-safety** — whether an API is safe to call from multiple threads

**ZH 常用对应：**
- 竞态条件 (race condition) / 死锁 / 活锁 / 饿死 / 锁竞争 / 线程安全

### Networking

- **Latency** — time from request start to response received
- **Throughput** — requests per unit time
- **P50 / P95 / P99** — percentile latencies (use the specific number)
- **Retry storm** — a chain of retries amplifying load
- **Backpressure** — a signal back up the pipeline saying "slow down"
- **Circuit breaker** — open on repeated failures to protect downstream
- **Head-of-line blocking** — slow request blocks requests behind it in queue

### Data

- **Idempotent** — repeated application gives same result
- **At-least-once / exactly-once** — delivery semantics
- **Eventual consistency** — reads may see stale values briefly
- **Cache invalidation** — one of the two hard things
- **Hot key** — a key with disproportionate traffic

---

## Tier 2: Use with care / 谨慎使用 (sharp listeners probe these)

You must understand the mechanism if you say these. A tech lead will ask "where specifically?" and you need an answer.

### Distributed systems

- **CAP theorem** — consistency / availability / partition tolerance tradeoff
  - Common misuse: invoked for non-partition-related issues. The tradeoff *only* applies during network partition.
  - If you use this, be ready to say *which* of C or A you chose and why.

- **PACELC** — else-case extension of CAP when there's no partition (latency vs consistency)
  - Rarely used; name-dropping PACELC suggests you've read recent papers.

- **Lamport clocks / vector clocks** — logical time ordering
- **Two-phase commit (2PC)** — classic distributed transaction
- **Saga pattern** — distributed transaction via compensating actions
- **Quorum** — (r + w > n) in Dynamo-style systems

### Systems design

- **Amdahl's law** — speedup is capped by sequential portion
- **Little's law** — L = λW (average queue length = arrival rate × wait time)
- **Bloom filter** — space-efficient probabilistic set
- **LSM tree** — log-structured merge tree (RocksDB, Cassandra)
- **WAL** — write-ahead log

### Compilation / runtime

- **Tail-call optimization**
- **Escape analysis**
- **Just-in-time (JIT)**
- **Ahead-of-time (AOT)**
- **Reference counting vs tracing GC**

---

## Tier 3: Handle with extreme care / 高危术语

These terms have specific, narrow meanings. Misusing them in front of someone who knows them well is credibility suicide.

### Cryptography

- **Constant-time comparison**
- **Forward secrecy**
- **Key rotation**
- **MAC vs signature**
- **Nonce vs IV vs salt**

**Rule:** If you don't know the difference between an IV, a nonce, and a salt, do not drop crypto jargon. Get caught once, you get a reputation.

### Machine learning / stats

- **Overfitting / underfitting**
- **Regularization**
- **Bias-variance trade-off**
- **P-value**
- **Statistical power**

**Rule:** ML/stats terms are frequently misused in engineering contexts. Use only if your audience doesn't know them better than you — and even then, it's risky.

### Formal verification / type theory

- **Sound vs complete**
- **Refinement types**
- **Totality**
- **Strict vs lazy evaluation**

**Rule:** Type theorists will hear you. Don't try.

---

## Fake-sounding but real / 听着假但是真的

Terms newcomers might think are made up but are real and usable:

- **Bikeshedding** — arguing over trivial details (real)
- **Yak shaving** — recursive incidental work (real)
- **Heisenbug** — bug that disappears when observed (real)
- **Mandelbug** — bug so complex you can't characterize it (real)
- **Schroedinbug** — bug that wasn't happening until someone read the code (real)
- **Priority inversion** — real scheduling phenomenon, not a meme

These land well with senior engineers because knowing them is a low-grade tribal signal.

---

## Real-sounding but fake / 听着真但是假的

Terms that do *not* mean what they sound like, or don't exist:

- **Proactive concurrency** — not a thing
- **Organic scaling** — buzzword, no technical content
- **Synergistic caching** — buzzword bingo
- **Holistic latency** — not real
- **Dynamic consistency** — not a defined term

If you hear these, whoever said them is bluffing.

---

## Phrases that signal seniority / 显老道

Pair a concept with a calibrated observation. These sound senior:

- *"Classic X under Y"* — e.g., *"Classic thundering herd under cache-miss storm."*
- *"We're [in / at the edge of] the [Z] regime."* — e.g., *"We're at the edge of the throughput regime where Little's law starts to bite."*
- *"The constant factor matters here."* — signals awareness that big-O isn't everything
- *"Pathological case"* — names a rare failure mode without sounding alarmist
- *"Shape of the data"* — rather than "data" — signals you care about distributions
- *"Ordering guarantees"* — when talking about queues/streams
- *"Failure mode"* — when talking about incidents

**ZH 对应（也显老道）：**
- *"典型的 [X] 在 [Y] 情况下"*
- *"这是 [某模型] 的 pathological case"*
- *"数据的形状"* (instead of just "数据")
- *"[系统] 的失败模式"*

---

## Phrases that signal bluffing / 显露马脚

Avoid — they mark you as not-quite-there:

- *"At scale"* (used without specifying scale)
- *"Highly optimized"* (without a number)
- *"Architecture concerns"* (vague)
- *"Low-level stuff"* (signals you can't name the actual level)
- *"It's about concurrency"* (which part?)
- *"Memory issue"* (which memory? which kind of issue?)

**ZH 马脚：**
- *"高并发下的问题"* (具体是哪种？)
- *"底层的事"* (哪一层？)
- *"架构问题"* (哪个架构？)
- *"数据量大了会有问题"* (多大？什么问题？)

---

## How the skill should use this

When generating a `technical`-style excuse:

1. Start from the user's actual situation
2. Pick terms from Tier 1 that accurately describe it
3. Only use Tier 2 if the user has confirmed they understand the mechanism
4. Never use Tier 3 unless the user has specifically asked and shown domain knowledge
5. Flag in the output: *"This line uses [term] — be ready to explain [mechanism] if asked."*

That last step is the critical one. The skill isn't just generating words; it's warning the user about the follow-up question they're about to receive.

skill 在生成技术派借口时，关键是最后一步：提醒用户"这个词可能被追问 [机制]，准备好"。不只给句子，要给追问预案。
