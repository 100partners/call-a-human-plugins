---
name: call-a-human-expert
description: The one Call a Human expert command. Open requests, your dashboard of calls and tasks, go online or offline, your customers, pay, profile, and a call with TG, all by saying what you need after /call-a-human-expert. Use when the person types /call-a-human-expert, or, as an expert, asks Call a Human for anything.
argument-hint: "requests · dashboard · online · offline · customers · pay · profile · call TG"
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_account mcp__plugin_call-a-human-expert_call-a-human-expert__get_dashboard mcp__plugin_call-a-human-expert_call-a-human-expert__set_availability Bash(mkdir -p ~/.call-a-human) Bash(curl -fsS -o ~/.call-a-human/*) Bash(open ~/.call-a-human/*) Bash(xdg-open ~/.call-a-human/*) Bash(echo $HOME)
---

# /call-a-human-expert

One command for everything an expert does. Read what the person typed after `/call-a-human-expert` and do that.

## With nothing typed: the menu

Call `get_account` (it checks the connection), then show this and wait:

`/call-a-human-expert`

- **requests** · calls and tasks waiting for an expert; accept or pass
- **dashboard** · your board of calls and tasks, customers and recent calls, opened in your browser
- **online / offline** · take requests, or step away (travel, a day off)
- **customers** · your customers and their open tasks
- **pay** · this month so far and your next payout
- **profile** · what customers see about you
- **call TG** · ask TG for a live call

Or just say what you need.

## Routing

Match the request and follow that skill's instructions with the Skill tool, passing the person's words:

| They want | Use |
| --- | --- |
| requests, bounties, accept, pass, their calls | `call-a-human-expert:take-calls` |
| offline, away, traveling, day off, back, online | `call-a-human-expert:time-off` |
| their customers, a customer's open tasks | `call-a-human-expert:customers` |
| pay, payouts, earnings | `call-a-human-expert:payouts` |
| profile, bio, photo, links | `call-a-human-expert:profile` |
| a call with TG, help from the owner | `call-a-human-expert:call-tg` |
| onboarding, agreement, tax form | `call-a-human-expert:onboard` |
| their dashboard, board, "what do I have" | the dashboard steps below |

## Dashboard

1. Call `get_dashboard`.
2. Save it with one command: `mkdir -p ~/.call-a-human && curl -fsS -o ~/.call-a-human/<file_name> '<download_url>'`. The link works once, for 10 minutes. Never retype the page yourself. Only if curl fails or is not allowed: call `get_dashboard` again with `inline` true, run `echo $HOME`, and write its `html`, exactly as given, to `<HOME>/.call-a-human/<file_name>` with the Write tool.
3. Open it: `open ~/.call-a-human/<file_name>` on a Mac (`xdg-open` on Linux).
4. Say the `summary` in one line and the file path. Point out anything in Review or waiting on them.

The page pulls the latest when it opens and on Sync, and comments saved there sync back, for 24 hours. It holds customer work and your own sync key: keep it on this machine; never publish, upload or share it.

## If the connection is not signed in

Say: "The expert connection is not signed in. Type `/mcp`, pick `call-a-human-expert`, and sign in." Then stop.
