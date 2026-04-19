# Arsenal: Environment Blame / 甩给环境

When the problem is *where* the code ran, not the code itself. Covers OS-level, machine-level, CI, network, infrastructure, container, and toolchain.

问题出在"代码跑的地方"，不是代码本身。涵盖系统、机器、CI、网络、基础设施、容器、工具链。

---

## The environment tiers / 环境分级

Different environmental excuses have different baseline believability:

| Category | Example | Baseline |
|---|---|---|
| Hardware-level | CPU, memory, disk on a node | ⭐⭐⭐ · 🔥🔥🔥 (rarely actually it) |
| OS-level | Kernel version, `ulimit`, file descriptors | ⭐⭐⭐⭐ (often real) |
| Container / runtime | Docker resource limits, JVM heap | ⭐⭐⭐⭐ (often real) |
| Config | env vars, feature flags, DNS | ⭐⭐⭐⭐⭐ (most common true cause) |
| Network | Firewall rules, VPC peering, latency | ⭐⭐⭐ · 🔥🔥🔥 (easy to claim, hard to prove) |
| CI / build | CI runner, build cache, dependencies | ⭐⭐⭐⭐ (verifiable) |
| Local-only | *"Works on my machine"* | ⭐⭐ · 🔥🔥🔥🔥 (meme status) |

---

## The core test / 核心自检

Before deploying an environmental excuse, run through:

1. **Can you show the divergence?** — "env A behaves differently from env B" needs side-by-side evidence.
2. **Can you identify the specific environmental variable?** — "something in the environment" is 🔥🔥🔥🔥.
3. **Is it actually environmental or is it your code reacting to environment?** — often the second. Code that works in only one environment is code with an environmental assumption, which is usually your bug.
4. **Can the audience verify?** — if they can SSH in and check, great. If not, your credibility depends on your log quality.

---

## Ready-to-use lines by category

### Config drift

**EN:**
- *"[Env var / flag] wasn't set in [env]. Fixed by [what]."*
- *"Staging and prod drifted on [config]. Aligning them and adding a check."*
- *"[Flag] was rolled out to [N]% and this path is in the other [1-N]%."*

**ZH：**
- *"[环境] 里没设 [env var / flag]。已经 [具体修法]。"*
- *"staging 和 prod 在 [配置] 上对不齐。在对齐，同时加检查。"*
- *"[flag] 灰度到 [N]%，这条路径在另外 [1-N]% 里。"*

**Baseline:** ⭐⭐⭐⭐⭐ · 🔥 (super common, easy to verify)

---

### Container / runtime limits

**EN:**
- *"OOM-killed — container memory limit was too tight for the actual working set."*
- *"JVM heap sized for old workload; new pattern needs more."*
- *"File descriptor limit was 1024 — we're opening more than that under load."*

**ZH：**
- *"OOM 被杀了 —— 容器内存上限对实际工作集来说太紧。"*
- *"JVM 堆大小按老负载配的，新访问模式需要更多。"*
- *"文件描述符上限是 1024，我们在负载下打开的比这多。"*

**Baseline:** ⭐⭐⭐⭐ · 🔥

**Verify by:** dmesg for OOM, JVM GC logs, `ulimit -a` on the host.

---

### Network / DNS

**EN:**
- *"Turns out it was DNS. (It's always DNS.)"*
- *"Security group / firewall was blocking port [X] from [source] to [destination]."*
- *"VPC peering / subnet routing changed, didn't know."*
- *"Cross-region latency spike — [region A] → [region B] baseline moved from [N]ms to [M]ms."*

**ZH：**
- *"又是 DNS。"*
- *"安全组/防火墙挡了 [源] 到 [目的] 的 [端口]。"*
- *"VPC 对等 / 子网路由有变化，我不知道。"*
- *"跨 region 延迟抖动 —— [区域 A] 到 [区域 B] 的基线从 [N]ms 变成了 [M]ms。"*

**Baseline:** DNS ⭐⭐⭐⭐ (meme + often true). Generic "network flaky" ⭐⭐ · 🔥🔥🔥.

**Verify by:** `dig`, `traceroute`, VPC flow logs, cloud provider's network metrics.

---

### CI-specific

**EN:**
- *"CI runner was under resource contention — the test timed out on the runner, not the test."*
- *"Build cache was poisoned — force-rebuild fixed it."*
- *"CI uses [old image]; this code requires [new tool version]."*
- *"Flake rate on this test on main is [N]% — retriggered, it passed."*

**ZH：**
- *"CI runner 资源抢占，测试本身没挂，是 runner 超时。"*
- *"构建缓存坏了 —— 强制重建就好。"*
- *"CI 用的是 [老镜像]，代码需要 [新版本工具]。"*
- *"这个测试在 main 上抖动率 [N]%，重跑过了。"*

**Rule:** Cite specific CI run IDs where possible.

**Baseline:** ⭐⭐⭐⭐ with run ID. ⭐⭐ without.

---

### OS-level

**EN:**
- *"Kernel version [X] has a regression on [syscall] that got us. Patched in [X+1]."*
- *"File permissions / umask differed between environments."*
- *"`TZ` env var wasn't set, so timestamps drifted."*
- *"Locale (`LC_ALL` / `LANG`) mismatch broke sorting/comparison."*

**ZH：**
- *"内核 [X] 版对 [syscall] 有回归，[X+1] 修了。"*
- *"两个环境的文件权限 / umask 不一样。"*
- *"`TZ` 环境变量没设，时间戳漂了。"*
- *"Locale（`LC_ALL` / `LANG`）不一致，排序 / 比较出问题。"*

---

### Local-only / "Works on my machine"

This is the classic. See [lore.md](../lore.md). Use with knowing irony only.

**EN:**
- *"Works on my machine — but that means we have an environment-dependency I haven't found. Digging."*
- *"Can repro locally, can't repro in staging. Staging must have [something I don't know about]."*

**ZH：**
- *"我本地是好的 —— 但这就意味着我们有一个我还没找到的环境依赖。正在挖。"*
- *"本地能复现，staging 复现不了。staging 肯定有 [我还不知道的东西]。"*

**Rule:** Use only as a prelude to investigation, never as closure. *"Works on my machine, WontFix"* is a 🔥🔥🔥🔥 classic.

---

## Common failure modes of environment excuses

### The "something in the environment" vague-out

**EN:** *"It's some kind of environment issue."*
**ZH：** *"就是环境的问题。"*

This is 🔥🔥🔥 every time. Sharp listener immediately asks "what specifically in the environment?" and you have nothing.

**Fix:** Either narrow to one of the categories above, or drop the excuse and use `humble + investigating`.

---

### The "too convenient" pattern

If every hard bug you encounter turns out to be "environmental," your peers will notice the pattern. Real environment issues exist, but they're rarely the *majority* of causes. If you've used environment blame more than twice in a sprint, stop and reconsider.

如果你碰到的每个硬 bug 最后都是"环境问题"，同事会发现规律。真的环境问题存在，但不会是多数原因。一个 sprint 里用超过两次，停下来反思。

---

### The "I didn't actually check" catch

Sometimes you deflect to environment before checking. Someone then checks, finds it wasn't environmental. Big credibility hit.

**Preventive rule:** Only make environmental claims for things you've directly verified.

有时你还没检查就先甩给环境了。然后有人去验，发现不是环境问题 —— 口碑大损。

预防：只对你亲自验过的环境问题做断言。

---

## When they push back / 被追问应对

### They ask: "Which specific environmental thing?"

Don't improvise. If you don't know, admit it:

**EN:** *"I don't know yet. I've confirmed it behaves differently in [env A] vs [env B], but I haven't isolated what about the environment. Checking [list of things]."*

**ZH：** *"还不知道具体哪个。我确认了 [环境 A] 和 [环境 B] 行为不同，但还没定位是环境的哪一点。在看 [一堆东西]。"*

**Why:** Admitting you don't know yet, combined with naming what you're checking, preserves credibility. Pretending you know when you don't destroys it.

---

### They ask: "Why didn't our infra catch this?"

Good question. Answer constructively:

**EN:** *"Our config-drift checks don't cover [specific area]. Adding [check] to close that."*
**ZH：** *"我们的配置漂移检查没覆盖 [具体部分]。在加 [检查] 补上。"*

---

### They ask: "Is this going to keep happening?"

Name the structural fix:

**EN:** *"Only if we let the environments drift again. Adding [specific guard — CI check / infra-as-code assertion / alert]."*
**ZH：** *"只要环境再次漂移就会。已加 [具体防护 —— CI 检查 / IaC 断言 / 告警]。"*
