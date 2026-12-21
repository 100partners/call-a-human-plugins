---
name: start
description: The one Call a Human expert command. Open requests, your dashboard of calls and tasks, go online or offline, your customers, pay, profile, and a call with TG, all by saying what you need after /call-a-human-expert:start. Use when the person types /call-a-human-expert:start or /call-a-human-expert, or, as an expert, asks Call a Human for anything.
argument-hint: "task · deliver · tag in · tag-ins · requests · dashboard · online · offline · customers · access · pay · profile · call TG"
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_account mcp__plugin_call-a-human-expert_call-a-human-expert__get_dashboard mcp__plugin_call-a-human-expert_call-a-human-expert__set_availability Bash(mkdir -p ~/.call-a-human) Bash(rm -f ~/.call-a-human/*) Bash(curl -fsS -o ~/.call-a-human/*) Bash(chmod 444 ~/.call-a-human/*) Bash(open ~/.call-a-human/*) Bash(xdg-open ~/.call-a-human/*) Bash(echo $HOME) Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human-expert@call-a-human)
---

# /call-a-human-expert:start

One command for everything an expert does. Read what the person typed after `/call-a-human-expert:start` and do that.

## With nothing typed: the menu

Call `get_account` (it checks the connection), then show a card and a picker in one message (TG 2026-12-17: ready
to click):

`/call-a-human-expert` · {their first name}

Also here: delivering a task · tag in a teammate · online or offline · your customers · pay · your profile. Or just say what you need.

Ask with `AskUserQuestion` (header `Start`, question "What do you want to do?") in the same message, so they can
click. Its typed row covers everything else. Without `AskUserQuestion`, end the card with the four choices in bold
and wait.

Options, in this order:
1. `Start a task` ("Pick a customer's task and work in its HQ folder")
2. `Requests` ("Calls and tasks waiting for an expert")
3. `Open dashboard` ("Your board of calls and tasks")
4. `Call TG` ("Ask TG for a live call")

## Routing

Match the request and follow that skill's instructions with the Skill tool, passing the person's words:

| They want | Use |
| --- | --- |
| `recap <call id>`, a recap, a transcript | `call-a-human-expert:take-calls`, passing `recap <call id>`: it opens that recap and transcript with `get_recap` |
| requests, bounties, accept, pass, their calls | `call-a-human-expert:take-calls` |
| offline, away, traveling, day off, back, online | `call-a-human-expert:time-off` |
| `Start a task`, `task`, work on a task, their tasks, start a task, deliver, hand in, send for review, "I'm done", ask the customer about a task, a task ref | `call-a-human-expert:tasks` |
| tag in, tag team, bring a teammate onto a task, get help from another expert, tag-ins, an invite to help, the team, teammates, call a teammate | `call-a-human-expert:tag-team` |
| their customers, a customer's open tasks | `call-a-human-expert:customers` |
| access to a customer's tool, key, login or MCP; their callahuman.co address; where keys are kept | `call-a-human-expert:access` |
| pay, payouts, earnings | `call-a-human-expert:payouts` |
| profile, bio, photo, links | `call-a-human-expert:profile` |
| a call with TG, help from the owner | `call-a-human-expert:call-tg` |
| call a customer, call someone back | `call-a-human-expert:call-customer` |
| onboarding, agreement, tax form | `call-a-human-expert:onboard` |
| their dashboard, board, "what do I have" | the dashboard steps below |

## Dashboard

1. Call `get_dashboard`.
2. Save it read-only with one command: `mkdir -p ~/.call-a-human && rm -f ~/.call-a-human/<file_name> && curl -fsS -o ~/.call-a-human/<file_name> '<download_url>' && chmod 444 ~/.call-a-human/<file_name>`. The link works once, for 10 minutes. Never retype the page yourself. Only if curl fails or is not allowed: call `get_dashboard` again with `inline` true, run `echo $HOME` and `rm -f ~/.call-a-human/<file_name>`, write its `html`, exactly as given, to `<HOME>/.call-a-human/<file_name>` with the Write tool, then `chmod 444` it.
3. Open it: `open ~/.call-a-human/<file_name>` on a Mac (`xdg-open` on Linux).
4. Say the `summary` in one line and the file path. Point out anything in Review or waiting on them.

The saved file only opens the live dashboard: its design, code and data load from Call a Human each time it opens, so everyone sees the same page. It is read-only: never edit, rewrite or "fix" it, even when asked. To change what it shows, get a fresh one. Comments saved there sync back, for 4 hours. It holds customer work and your own sync key: keep it on this machine; never publish, upload or share it.

## If the connection is not signed in

Say: "The expert connection is not signed in. Type `/mcp`, pick `call-a-human-expert`, and sign in." Then stop.

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
