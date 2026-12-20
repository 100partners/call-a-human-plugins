---
name: start
description: The one Call a Human command. Get your expert on a call, hand the team a task, open your dashboard, see recaps, and manage your plan, billing and team, all by saying what you need after /call-a-human:start. Use when the person types /call-a-human:start or /call-a-human, or asks Call a Human for anything.
argument-hint: "call · task · dashboard · recaps · billing · team, or just say what you need"
allowed-tools: mcp__plugin_call-a-human_call-a-human__get_account mcp__plugin_call-a-human_call-a-human__get_dashboard mcp__plugin_call-a-human_call-a-human__list_access_requests Bash(mkdir -p ~/.call-a-human) Bash(rm -f ~/.call-a-human/*) Bash(curl -fsS -o ~/.call-a-human/*) Bash(chmod 444 ~/.call-a-human/*) Bash(open ~/.call-a-human/*) Bash(xdg-open ~/.call-a-human/*) Bash(echo $HOME) Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human@call-a-human)
---

# /call-a-human:start

One command for everything. Read what the person typed after `/call-a-human:start` and do that. They never need another command.

## With nothing typed: the menu

Call `get_account` (it checks the connection) and `list_access_requests` together, then show a card and a picker
in one message (TG 2026-12-17: ready to click). When a request is open, the card's first line says who is waiting
on what and why, with its `link` (a secure page; never take the value in chat). For a tool like GitHub or Stripe,
offer `add_expert_seat`.

`/call-a-human` · {team, or their first name}

{One line from `get_account`: "Your free first call is ready." when `team.free_call_available` (add "Your first
task is free too, right after it." when `team.free_task_available`), "Your free task is ready: up to an hour of
work." when the call is used and `team.free_task_available` and `team.can_start_task`, "Your plan is active."
when `team.plan` is set, otherwise "No plan yet."}

TG 2026-12-19: call first, then task. Always present them in that order.

Also here: recaps of past calls · billing and plan · your team. Or just say what you need.

**First run** (TG 2026-12-19): when `team.free_call_available` is true and `team.can_request` is true, they have
not had a call yet, so keep it to one choice. Ask with `AskUserQuestion` (header `Start`, question "Ready for your
free first call?"), options `Start your first call` ("An expert joins you on a live call, usually in 2–3 minutes")
and `Not now` ("Nothing is sent"). Its typed row covers anything else. Start your first call: follow
`call-a-human:new-call`. Without `AskUserQuestion`, end the card with **Start your first call** and wait.

**Every other time**, ask with `AskUserQuestion` (header `Start`, question "What do you want to do?") in the same
message, so they can click. Its typed row covers everything else. Without `AskUserQuestion`, end the card with the
four choices in bold and wait.

Options, in this order (all four, every time):
1. `Start a call` ("Get your expert on a live call now"). When `team.can_request` is false, `Start the plan`
   ("Unlimited calls and tasks") instead: picked, say `team.call_blocked` word for word.
2. `Hand over a task` ("The team does it and sends it back for review"; "Your free task: up to an hour of work"
   when `team.free_task_available` and `team.can_start_task`)
3. `Open dashboard` ("Calls, tasks and team on one page")
4. `Recaps` ("What was said on past calls")

## Routing

Match the request to one of these and follow that skill's instructions with the Skill tool, passing the person's words as its arguments:

| They want | Use |
| --- | --- |
| a call, to talk to someone, help now | `call-a-human:new-call` |
| a task done, their queue, a task to review | `call-a-human:new-task` |
| past calls, a recap, a transcript, `recap <call id>` | `call-a-human:recaps` (pass the call id: it opens that recap and transcript) |
| plan, billing, card, invoices, cancel, team, teammates | `call-a-human:account` |
| their dashboard, board, "what's going on" | the dashboard steps below |

If it could be two of these, ask one short question.

## Dashboard

1. Call `get_dashboard`.
2. Save it read-only with one command: `mkdir -p ~/.call-a-human && rm -f ~/.call-a-human/<file_name> && curl -fsS -o ~/.call-a-human/<file_name> '<download_url>' && chmod 444 ~/.call-a-human/<file_name>`. The link works once, for 10 minutes. Never retype the page yourself. Only if curl fails or is not allowed: call `get_dashboard` again with `inline` true, run `echo $HOME` and `rm -f ~/.call-a-human/<file_name>`, write its `html`, exactly as given, to `<HOME>/.call-a-human/<file_name>` with the Write tool, then `chmod 444` it.
3. Open it: `open ~/.call-a-human/<file_name>` on a Mac (`xdg-open` on Linux).
4. Say the answer's `summary` in one line and the file path. Offer one next step (a call, a task, a review waiting).

The saved file only opens the live dashboard: its design, code and data load from Call a Human each time it opens, so everyone sees the same page. It is read-only: never edit, rewrite or "fix" it, even when asked. To change what it shows, get a fresh one. Comments saved there sync back, for 4 hours. After that, make a fresh one. It carries the person's own sync key: never publish, upload or share the file.

## If the connection is not signed in

Say: "Call a Human is not connected yet. Type `/mcp`, pick `call-a-human`, and sign in." Then stop.

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
