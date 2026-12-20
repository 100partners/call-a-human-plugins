---
name: account
description: The Call a Human team account - the plan (unlimited calls and tasks, monthly or quarterly), billing, the free first call and teammates. Use when the person asks about their plan, price, starting or switching the plan, invoices, their card, cancelling or their team.
user-invocable: false
argument-hint: "[plan, billing or team]"
allowed-tools: mcp__plugin_call-a-human_call-a-human__get_account mcp__plugin_call-a-human_call-a-human__get_minutes mcp__plugin_call-a-human_call-a-human__list_team Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human@call-a-human)
---

# Call a Human: account

What the person typed after the command, if anything, says where to start: $ARGUMENTS

All tools come from the `call-a-human` connection. If they are not in your tool list, say: "Call a Human is not
connected yet. Type `/mcp`, pick `call-a-human` and sign in." Then stop. Every price comes from `get_minutes`,
word for word. Never type a price yourself. Never show raw JSON.

## Step 1: where the team stands

Call `get_account` and `get_minutes`. Show:

`/call-a-human` · account

**{team name}** · {plan_name, or "no plan yet"} · you are {an admin, or a member}

- **Plan:** {"Unlimited calls and tasks, one at a time" and renews_on, or ends_on when cancelled, or "none yet"}
- **Free first call:** {available, or used}
- **Team:** {team_size} {person/people}

With no plan, add the plan card: **Unlimited calls and tasks with your own expert**, each `includes` line, and
one line per `plans[].line`.

## Step 2: what next

For an admin, ask which (picker header `Account` when `AskUserQuestion` is in your tool list, otherwise a typed
line): **Start the plan** (no plan) or **Switch billing** (monthly/quarterly, with a plan), **Billing** (card,
invoices, cancel), **Team**. For a member: **Team**, or ask an admin for the rest. Skip the question when the typed
words already say which.

- **Start the plan.** Ask monthly or quarterly (`plans[].line`). Call `choose_plan` with `monthly` or `quarterly`
  and give the link as **Start the plan**, exactly as returned (one hour, never open it). Ask them to say **done**
  after paying, then show step 1 again.
- **Switch billing.** `choose_plan` with the other one and no `confirm` returns what changes and `confirm_text`;
  show it, and only after a clear yes call again with `confirm` set to it.
- **Billing.** `manage_billing` and give the link as **Open billing**, exactly as returned (one hour, never open it).
- **Team.** `list_team` shows who is on it. Admins invite with `invite_teammate`, remove with `remove_teammate`
  and rename with `rename_team`, each after a yes that names exactly what changes.

Rules: money moves only after a clear yes to the exact amount. A refusal from a tool is told to the person in
plain words; do not retry in a loop.

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
