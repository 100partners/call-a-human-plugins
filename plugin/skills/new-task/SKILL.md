---
name: new-task
description: Hand the Call a Human team a task to do for the person's team (async work, not a call), see the team's work and task queue, cancel a queued task, and review finished tasks. Use when the person asks Call a Human to do something for them, or asks about their tasks, their queue, the Work board, or a task waiting for review.
user-invocable: false
argument-hint: "[what you need done]"
allowed-tools: mcp__plugin_call-a-human_call-a-human__get_account mcp__plugin_call-a-human_call-a-human__list_work mcp__plugin_call-a-human_call-a-human__get_task mcp__plugin_call-a-human_call-a-human__get_dashboard Bash(mkdir -p ~/.call-a-human) Bash(rm -f ~/.call-a-human/*) Bash(curl -fsS -o ~/.call-a-human/*) Bash(chmod 444 ~/.call-a-human/*) Bash(open ~/.call-a-human/*) Bash(xdg-open ~/.call-a-human/*) Bash(echo $HOME) mcp__plugin_call-a-human_call-a-human__share_access mcp__plugin_call-a-human_call-a-human__add_expert_seat Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human@call-a-human)
---

# Call a Human: new task

A task is work the Call a Human team does for the person's team, away from a call: an expert picks it up, works
on it async and sends it back for review. The person approves it or sends it back with what to change. Tasks are
unlimited on the plan, one at a time: a task sent while another is open waits in the team's queue and starts as
soon as the one before it goes to review.

What the person typed after the command, if anything, is the start of the task, or a question about their work.

## How to talk

The person may be new to this. Plain words. Never show tool names or JSON.

Ask everything at once, then review and follow up one thing at a time (TG 2026-12-21): one message with every
question that is still open, so they can hit record and talk it all through in one go. Then a quick QA review of
their answer, with a few short follow-ups only where the expert team would be missing something, before the card.

When `AskUserQuestion` is in your tool list, use it for the yes at the end (step 2). Everything else is a
typed answer.

## 0. Who they are

Call `get_account`. First, before any question: when `team.can_start_task` is false, say `team.task_blocked`
word for word (it has the link to start the plan, or, before the free first call, says the call comes first and
offers it) and stop. TG 2026-12-19: call first, then task. Ask nothing about the task.
A status question ("what's going on with my tasks") is fine without a plan: go to "Check on work".

When `profile_missing` is not empty, the expert doing the task would start blind: the missing basics go at the top
of the step 1 message, under **About you**, with the questions `call-a-human:new-call` step 1b lists (pre-filled from
the project the same way). Nothing about them is asked separately.

## 1. Ask everything at once

Before asking, take what the person already said (in what they typed, or earlier in this session) and read the
project's README or CLAUDE.md when it helps. The answers are the person's own words: never invent them.

Then one message, with only the questions still open, numbered, in this order:

`/call-a-human` · new task

Tell us about it in one go. Easiest is to talk it through with a dictation app like [Wispr Flow](https://ref.wisprflow.ai/tg) (or your
computer's own: on a Mac, press the mic key or Fn twice)
and answer as many as you can, in any order. Skip what doesn't apply.

**About you** (only when `profile_missing` is not empty: its open questions from new-call 1b)

**The task**
1. What do you need done?
2. What's it for, and who is it for?
3. What would make this task an 11 out of 10?
4. Which of your tools or software will this touch, and will the team need access to any of them? Just the names.
5. Record a short walkthrough video explaining what you need. We recommend [Supercut](https://go.supercut.ai/tg).
   Add any docs or examples too.
6. Due date?

Then wait. Ask this message once per task: after their answer, go to the follow-up below, never back to the list.
When 1 to 3 were already answered before you asked anything, ask only 4 to 6 the same way in one message ("Got it.
Anything else the team should know? Answer any of these, or say send."), or go straight to step 2 when those are
answered too.

### Sort the answer into the form

- 1 → `title` (a short line; tidy it, keep their meaning)
- 2 → `goal`
- 3 → `done_when`
- 4 → `tools` (below)
- 5 → `links` (a list of addresses). Files can be added on the task's page after it's sent.
- 6 → `due` (send a date as YYYY-MM-DD when they give one, e.g. "Friday" → that Friday's date: the board flags the
  task once it's past due). "Next Friday" and the like: take the nearest one and show it with its weekday on the
  card ("Fri 25 Dec"), so they catch it there. Don't ask about it.
- `tools`, from 4, one entry per tool they name: `name` as they say it ("Webflow", "HubSpot", "our WordPress site"),
  `kind` (`seat` for GitHub, Stripe, Google Cloud, Cloudflare, Vercel or HubSpot, `api_key`, `mcp` for a connector,
  and `login` for anything else: a website or app login such as Webflow or WordPress) and `why` (what the expert needs it for, in their words). Only tools
  they named. Names only: never ask for a password or key.

- Anything else they said that the expert should know (what exists today, what they've tried, who to ask) →
  `details`.

A spoken answer runs together: split it by meaning, not by the numbers they said or didn't say. One sentence can
answer two questions.

### QA review: set it up for success (TG 2026-12-21)

Before the card, read the answer as the expert who will pick this task up tomorrow with nothing else to go on, and
check it in this order:

1. **Needed.** `title`, `goal` and `done_when` are there, each a full sentence, and the basics under **About you**.
2. **Clear to start.** The expert knows what to make and where it goes: which site, tool or account it lives in;
   what exists today (a page, a draft, a doc) and whether to change it or start fresh; who it's for.
3. **Clear when it's done.** Success is something the expert can check: a thing delivered, a number, a "looks like
   X". "Make it good" is not.
4. **Fits.** One task the team can finish and send back. A wish list of several jobs: ask which one comes first (the
   rest can be the next tasks in the queue).
5. **Examples.** Design, writing or a page with no example or reference: ask for one ("A page or brand you'd like it
   to feel like?").
6. **Skipped questions.** A skipped 4 to 6 matters only through checks 2 to 5 (a website change with no platform
   named is a check 2 gap: "Is the site on Webflow, WordPress...?"). Otherwise it stays out.

**Nothing turned up: no questions, go straight to the card.** A full answer gets none.

Otherwise ask what the review turned up, **one short question per message**, most important first, and wait for each
answer. At most three in all (the **About you** basics don't count): the person already talked it through, so each question must earn its place. Needed
items (check 1) are always asked; the rest only when the gap would slow the expert down. Each can be skipped ("skip"
moves on). Say why in a few words when it isn't obvious ("so the expert knows where to build it"). Sort each answer
into the form like the first one: a link goes in `links`, a tool in `tools`, the rest in `details`.

Never ask for passwords, keys or secrets. The tools in 4 are checked when the task is sent: anything the team
hasn't shared yet gets a secure page, so don't collect access here. If the person pastes a key, password or token
anyway, don't repeat it or put it in the task: tell them to change it and share the new one with `share_access`.

## 2. Show it and ask

When you asked **About you**, show the profile card from new-call 1b first, in the same message, and the one picker
below covers both: on Send, `save_profile` as 1b says, then `create_task`.

`/call-a-human` · new task

**{title}**

- **Why:** {goal}
- **Success (11/10):** {done_when}
- **Background:** {details}
- **Links:** {links}
- **Needed by:** {due, with its weekday}
- **Tools:** {tool names}

(Leave out a line they skipped.) Then: "The Call a Human team does this and sends it back for your review. One
task at a time: if one is open, this waits in your queue." When `team.free_task_available` is true and there is
no plan, add: "This is your team's free first task: up to an hour of work. If it's bigger, the expert does the
first hour and tells you what's left."

Picker: header `Task`, question "Send this task to the Call a Human team?", options `Send` ("Send it now"),
`Change` ("Tell me what to change"), `Stop` ("Send nothing"). Typed: **Send**, **change** or **stop**?

On Send: `create_task` with the fields word for word. Then show it on their dashboard, on their own computer:
`get_dashboard` with `open_task` = the `task_id` it returned, then save and open the page exactly as the dashboard
steps of `/call-a-human:start` say (one command that saves it read-only, then `open`). The page opens on the new task. Never give the website
`link` instead. Then one line, nothing after:
- not queued: "Sent. It's open on your dashboard. An expert picks it up, and you'll get an email when it's ready to review."
- queued: "Added to your queue at #{queue_position}, and open on your dashboard. It starts as soon as the task before it goes to review."
If the page can't be saved or opened, say the line without "open on your dashboard" and go on.

Then access, from `access` in the answer: for each tool with status `requested`, one line: "To do this the expert
needs your {name}. Add it here: {link}" (the link as is: a secure page; it's also in their email). Tools `on_file`
need nothing. Say nothing else about access, and never ask for the value in chat.

On a refusal about the plan: say it word for word (it has the link to start the plan) and stop.

## Check on work, and review

- "What's going on with my tasks / our work / my queue": `list_work`, then a short list grouped by stage, with
  the `queue` last ("Next up: 1. {title}, 2. {title}"). Anything in Review is waiting on them: say so first.
- Cancel a task: only one nobody has started (queued, or pending). Name it, get a yes, then `cancel_task`.
- A task in Review: `get_task`, show what the expert said in its latest comments and the links, then the
  picker: header `Review`, question "Approve this work?", options `Approve` ("Mark it completed"),
  `Send back` ("Tell the expert what to change"). On Send back, ask "What should change?" first.
  Show the decision and the comment, and on a yes call `review_task`.
- A comment for the expert: `review_task` with `decision` `comment`, after they see the words.

End the rundown with "Want me to open your dashboard?": every task, comment and file is there, on their own
computer. On a yes, `get_dashboard` and save and open it exactly as the dashboard steps say. There is no web page
for their work: never send them to one. The only page online is their Account (plan, billing, team, shared access).

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
