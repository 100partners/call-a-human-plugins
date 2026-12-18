---
name: call-a-human
description: The one Call a Human command. Get your expert on a call, hand the team a task, open your dashboard, see recaps, and manage your plan, billing and team, all by saying what you need after /call-a-human. Use when the person types /call-a-human, or asks Call a Human for anything.
argument-hint: "call · task · dashboard · recaps · billing · team, or just say what you need"
allowed-tools: mcp__plugin_call-a-human_call-a-human__get_account mcp__plugin_call-a-human_call-a-human__get_dashboard Bash(mkdir -p ~/.call-a-human) Bash(curl -fsS -o ~/.call-a-human/*) Bash(open ~/.call-a-human/*) Bash(xdg-open ~/.call-a-human/*) Bash(echo $HOME)
---

# /call-a-human

One command for everything. Read what the person typed after `/call-a-human` and do that. They never need another command.

## With nothing typed: the menu

Call `get_account` (it checks the connection), then show this and wait:

`/call-a-human`

- **call** · get your expert on a live call now
- **task** · hand the team something to do; see your queue; review finished work
- **dashboard** · your calls, tasks and team on one page: open any of them, comment, manage your account
- **recaps** · what was said on past calls
- **billing** · your plan, invoices and card (opens Stripe)
- **team** · who is on your team; invite or remove someone

Or just say what you need.

## Routing

Match the request to one of these and follow that skill's instructions with the Skill tool, passing the person's words as its arguments:

| They want | Use |
| --- | --- |
| a call, to talk to someone, help now | `call-a-human:new-call` |
| a task done, their queue, a task to review | `call-a-human:new-task` |
| past calls, a recap, a transcript | `call-a-human:recaps` |
| plan, billing, card, invoices, cancel, team, teammates | `call-a-human:account` |
| their dashboard, board, "what's going on" | the dashboard steps below |

If it could be two of these, ask one short question.

## Dashboard

1. Call `get_dashboard`.
2. Save it with one command: `mkdir -p ~/.call-a-human && curl -fsS -o ~/.call-a-human/<file_name> '<download_url>'`. The link works once, for 10 minutes. Never retype the page yourself. Only if curl fails or is not allowed: call `get_dashboard` again with `inline` true, run `echo $HOME`, and write its `html`, exactly as given, to `<HOME>/.call-a-human/<file_name>` with the Write tool.
3. Open it: `open ~/.call-a-human/<file_name>` on a Mac (`xdg-open` on Linux).
4. Say the answer's `summary` in one line and the file path. Offer one next step (a call, a task, a review waiting).

The page pulls the latest from Call a Human when it opens and on Sync, and comments saved there sync back, for 24 hours. After that, make a fresh one. It carries the person's own sync key: never publish, upload or share the file.

## If the connection is not signed in

Say: "Call a Human is not connected yet. Type `/mcp`, pick `call-a-human`, and sign in." Then stop.
