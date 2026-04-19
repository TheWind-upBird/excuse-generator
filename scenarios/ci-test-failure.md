# Scenario: CI / test failures / CI 挂了、测试挂了

**Situation:** Your PR's CI is red. Tests are failing. A flaky test is blocking merge. Coverage dropped. You need to explain why it's not green.

**处境：** PR 的 CI 红了、测试挂了、一个 flaky test 卡着你合不进去、覆盖率下降，得解释为什么不是绿的。

---

## First: is it actually flaky? / 先判断是真 flaky 还是真 bug

Before picking an excuse, be honest with yourself:

挑借口之前，先对自己诚实：

| Signal | Likely actually flaky | Likely a real bug you introduced |
|---|---|---|
| Passed yesterday on main | ✅ | |
| Fails only in CI, passes locally | ⚠️ both possible | |
| Fails only on your branch | | ✅ |
| Started failing after your changes to [area] | | ✅ |
| Test was passing in a rebase of main before your merge | ✅ | |
| Fails in the file you just edited | | ✅ |

If you're in the right column and you use a "flaky test" excuse, you will get caught within one deploy cycle. See [blacklist.md](../blacklist.md).

---

## Primary lines by situation

### → "Flaky test" framing (when genuinely flaky)

**EN:**
> "This test has a [N]% flake rate on main — it's not related to my change. Retriggered and it passed. Opening a ticket to stabilize it."

**ZH：**
> "这个测试在 main 上本来就有 [N]% 的抖动率，跟我这次改动无关。重跑过了。开了个 ticket 跟进稳定性。"

**Ratings:** Believability ⭐⭐⭐⭐ (with data) / ⭐⭐ (without) · Backfire 🔥 / 🔥🔥🔥🔥 · Fit ✅

**Hard rule:** Only use if you can cite the flake rate. Otherwise it's 🔥🔥🔥🔥.

---

### → "Unrelated failure on main" framing

**EN:**
> "Checked: this failure exists on main as of [commit]. Not caused by my PR. I'll wait for the main fix or rebase, whichever is faster."

**ZH：**
> "查过了：这个失败在 main 上从 [commit] 开始就有了，不是我这个 PR 引入的。等 main 修掉再 rebase。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ (with commit link) · Backfire 🔥 · Fit ✅

---

### → "Environmental CI issue" framing (use carefully)

**EN:**
> "CI infra flaked — the runner timed out on [job], not the test itself. Retried and it's green."

**ZH：**
> "CI 本身抖了 —— [job] 的 runner 超时，不是测试本身挂了。重跑绿了。"

**Ratings:** Believability ⭐⭐⭐ (verify with runner logs) · Backfire 🔥🔥🔥 · Fit ✅

**Warning:** Senior engineers will check runner logs. Don't use if the runner actually failed at assertion time.

---

### → Coverage dropped

**EN:**
> "Coverage dropped [X]% because [added new code path / removed test due to refactor]. Net-new lines are covered at [Y]%; the drop is [in deleted test code / untested legacy area]. Opening a follow-up to cover [area]."

**ZH：**
> "覆盖率降了 [X]%，因为 [新增了代码路径 / refactor 删了测试]。新增部分覆盖率 [Y]%；下降主要在 [被删的测试代码 / 老的没测区域]。开了 follow-up 追加 [区域] 的测试。"

**Ratings:** Believability ⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**Rule:** If coverage dropped and your new code is untested, don't use this. Fix the coverage.

---

### → Test is slow / timing out

**EN:**
> "[Test] timed out. It's historically slow (~[N]s near the limit); I'm not confident it was my change. Let me add [X] to reduce the hot path before re-running."

**ZH：**
> "[测试] 超时了。这个测试本来就慢（接近阈值），不太确定是不是我改的。我先加 [X] 降一下开销再跑。"

---

### → You broke a test and you know it

**EN:**
> "That failure is from my refactor. Pushing a fix now."

**ZH：**
> "那个失败是我 refactor 弄的，正在推修复。"

**Ratings:** Believability ⭐⭐⭐⭐⭐ · Backfire 🔥 · Fit ✅

**The fast-admit move wins.** Every time.

---

## When senior engineer asks specifics / 资深工程师追问

**They ask:** "Which test? Show me the failure."

Don't paraphrase. Share the exact error:

**EN:**
> "`test_user_retry_policy_on_4xx` — asserts retry count is 3 for 429s. My change set it to 2 by mistake in [line]. Fix pushed."

**ZH：**
> "`test_user_retry_policy_on_4xx` —— 断言 429 时重试 3 次。我在 [行] 写错成 2 了。修复已推。"

**They ask:** "How many times have you re-triggered?"

Honest answer. If the answer is >3, admit and investigate instead.

**EN:**
> "Retriggered 4 times, 2 pass / 2 fail. Not a clean flake — digging in now."

**ZH：**
> "重跑 4 次，2 过 2 挂。这不算干净的 flake，正在深入查。"

---

## Do NOT use / 禁用

- ❌ "Flaky test" when it's never flaked before on main
- ❌ Retrying >5 times hoping for a green without investigating
- ❌ "It works locally" for CI failures (see [lore.md](../lore.md))
- ❌ Merging with `--force` / bypassing CI without explicit approval
- ❌ Disabling a failing test and calling it "unstable" in a commit message without a ticket
- ❌ "Coverage drop is fine, we'll add tests later" (read: we won't)

- ❌ 在 main 上从没 flake 过的测试说它"flaky"
- ❌ 盲目重跑超过 5 次
- ❌ CI 挂了回"本地没问题"
- ❌ 没经批准强推绕过 CI
- ❌ 关掉失败测试、commit message 写"unstable"而且不开 ticket
- ❌ "覆盖率下降没事，以后补"（≈ 不补了）

---

## The nuclear option: disable the test

Sometimes you actually do need to temporarily skip a test to ship. Here's how to do it without poisoning your reputation:

**Required before skipping any test:**

1. Open a ticket. Link it in the skip annotation.
2. Add a comment in the test file naming yourself as the one who disabled it.
3. Assign the ticket to yourself (or explicitly to someone with their agreement).
4. Set a hard deadline (next sprint).

**Template:**

```python
@pytest.mark.skip(reason="Disabled 2026-04-17 by @you. See JIRA-1234. Must be re-enabled by 2026-05-01.")
```

The skill will refuse to generate "just skip the test" language that doesn't include all four.
