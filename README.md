<h1 align="center">excuse-generator</h1>

<p align="center">
  <i>A Claude Code skill for when you need to explain why software is software.</i><br>
  <i>一个 Claude Code skill，专门帮你解释软件为什么是软件。</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/bilingual-EN%20%7C%20ZH-purple">
  <img src="https://img.shields.io/badge/license-MIT-lightgrey">
</p>

---

## What it does

Takes an engineering situation that went sideways — stuck bug, missed deadline, failed demo, PR you don't want to lose, VP cue-up, blank weekly report, role handoff — and returns one line you can actually send, tuned for the audience, with a believability and backfire-risk rating and a pushback plan.

把一个工程翻车现场 —— 修不动的 bug、赶不上的 deadline、挂掉的 demo、被怼的 PR、老板突然点名、周报没得写、离职交接 —— 变成一条可以直接发送的话术：按对象调校，带可信度和翻车风险评分，附被追问的应对。

## What it refuses to do

Invent technical causes you haven't confirmed. Invent impact numbers. Write anything a future-you in a deposition would regret. See [docs/ethics.md](docs/ethics.md).

## Install

```bash
git clone https://github.com/<you>/excuse-generator.git
cd excuse-generator && bash install.sh   # or .\install.ps1 on Windows
```

Installs to `~/.claude/skills/excuse-generator/`.

## Use

Describe the situation in any Claude Code session:

```
> I told my PM Friday. It's Wednesday and I'm 40% through.

> Reviewer keeps asking me to change X. I have a reason. How do I push back?

> 老板全员会突然问我 [项目] 进度，我答砸了。补救。
```

## Output shape

```
Scenario · Audience · Style
Primary line (ready to paste)
Backup lines (2–3 alternatives)
Ratings: Believability ⭐ · Backfire 🔥 · Fit ✅/⚠️/❌
If they push back: …
Do NOT use: …
```

## Inside

| Path | What |
|---|---|
| [SKILL.md](SKILL.md) | Entry point Claude reads first |
| [scenarios/](scenarios/) | 13 trainwrecks (bug-stuck, deadline, demo, exec-cue, weekly-report, departure, …) |
| [arsenal/](arsenal/) | Classics (50 table rows), technical jargon, blame vectors, philosophical bombs, AI-blame |
| [styles.md](styles.md) · [targets.md](targets.md) | 7 voices · 7 audiences, each tuned separately |
| [blacklist.md](blacklist.md) | Refusal rules — security / legal / user data |
| [ratings.md](ratings.md) · [combos.md](combos.md) · [lore.md](lore.md) | Scoring · escalation · cross-cultural notes |
| [docs/ethics.md](docs/ethics.md) · [docs/faq.md](docs/faq.md) · [docs/usage.md](docs/usage.md) | When NOT to use · FAQ · invocation modes |

## License

MIT. Use responsibly. Ethics: [docs/ethics.md](docs/ethics.md).
