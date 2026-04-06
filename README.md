# claude-statusline ⚡

> A custom status line script for **Claude Code** that surfaces real-time session metrics directly in your terminal.

![Claude Statusline Preview](statusline-preview.png)

---

## What it shows

```
[Sonnet 4.6] 📁 C:\Users\...\QuantumMind | 5h: 47% | 7d: 18%
████████░░░░  17% | $0.58 | ⏱ 53m 1s | +24/-4
```

| Variable | JSON Field | Description |
|---|---|---|
| `MODEL` | `model.display_name` | Active model name |
| `DIR` | `workspace.current_dir` | Current working directory |
| `COST` | `cost.total_cost_usd` | Total session cost in USD |
| `PCT` | `context_window.used_percentage` | Context window usage % |
| `DURATION_MS` | `cost.total_duration_ms` | Total session time in ms |
| `RATE_5H` | `rate_limits.five_hour.used_percentage` | 5-hour rate limit usage % |
| `RATE_7D` | `rate_limits.seven_day.used_percentage` | 7-day rate limit usage % |
| `LINES_ADD` | `cost.total_lines_added` | Lines of code added this session |
| `LINES_REM` | `cost.total_lines_removed` | Lines of code removed this session |

---

## Usage

```bash
bash statusline-command.sh
```

Configure it as your Claude Code status line command in your settings.

---

## Why

Knowing your context %, cost, and rate limits in real time helps you manage Claude Code sessions more efficiently — especially if you're on a subscription plan and want to avoid hitting limits mid-task.

---

## License

MIT
