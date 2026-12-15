---
name: account
description: The Call a Human team account - minutes left, the plan, top-ups, auto top-up, billing and teammates. Use when the person types /call-a-human:account, or asks how many minutes or hours are left, about their plan, upgrading, topping up, invoices, their card or their team.
argument-hint: "[minutes, plan, top up, billing or team]"
allowed-tools: mcp__plugin_call-a-human_call-a-human__get_account mcp__plugin_call-a-human_call-a-human__get_minutes mcp__plugin_call-a-human_call-a-human__list_team
---

# Call a Human: account

What the person typed after the command, if anything, says where to start: $ARGUMENTS

All tools come from the `call-a-human` connection. If they are not in your tool list, say: "Call a Human is not
connected yet. Type `/mcp`, pick `call-a-human` and sign in." Then stop. Every number and price comes from
`get_minutes`, word for word. Never type a price yourself. Never show raw JSON.

## Step 1: the balance

Call `get_account` and `get_minutes`. Show:

`/call-a-human` · account

**{team name}** · {plan, or "no plan yet"} · you are {an admin, or a member}

- **Time left:** {minutes_left as hours and minutes}
- **Used in the last 30 days:** {used}
- **Auto top-up:** {on or off}
- **Free first call:** {available, or used}

When time left is under 30 minutes and auto top-up is off, add one line offering a top-up (admins) or saying to
ask an admin (members, naming the admins from `list_team`).

## Step 2: what next

For an admin, ask which (picker header `Account` when `AskUserQuestion` is in your tool list, otherwise a typed
line): **Buy minutes** (pay as you go, when there is no plan), **Top up** (with a plan), **Plan** (choose or change), **Auto top-up**, **Billing** (card, invoices, cancel), **Team**.
For a member: **Team**, or ask an admin for the rest. Skip the question when the typed words already say which.

- **Buy minutes.** Pay as you go, no subscription. Show each entry of `packs` as one line: "{minutes} minutes
  for {price} ({per_hour} an hour, save {saving})", leaving out the saving when it is null. Ask which, call
  `buy_minutes` with its `minutes` and give the link as **Buy {minutes} minutes**, exactly as returned (one hour,
  never open it). Ask them to say **done** after paying, then show step 1 again.
- **Plan.** No plan: show each entry of `plans` as one line (its `line`), ask which, call `choose_plan` with it
  and give the link as **Start {plan}**, exactly as returned (one hour, never open it). Ask them to say **done**
  after paying, then show step 1 again. A plan running: `choose_plan` with the new plan and no `confirm` returns
  what changes and `confirm_text`; show it, and only after a clear yes call again with `confirm` set to it.
- **Top up.** Packs of 1, 5 or 10 hours at the plan's rate (`plans[].top_up_packs` for their plan). Ask which pack.
  Call `top_up` with its `hours` and no `confirm`: it charges nothing and returns the price and `confirm_text`.
  Show "{hours} for {price}, charged now to your team's card." and only after **Buy** call again with `confirm`
  set to `confirm_text` exactly.
- **Auto top-up.** Say what it does and costs (from `get_minutes`: one hour at the plan's rate when the team falls
  under 30 minutes) and switch it with `set_auto_top_up` after a yes.
- **Billing.** `manage_billing` and give the link as **Open billing**, exactly as returned (one hour, never open it).
- **Team.** `list_team` shows who is on it. Admins invite with `invite_teammate`, remove with `remove_teammate`
  and rename with `rename_team`, each after a yes that names exactly what changes.

Rules: money moves only after a clear yes to the exact amount. A refusal from a tool is told to the person in
plain words; do not retry in a loop.
