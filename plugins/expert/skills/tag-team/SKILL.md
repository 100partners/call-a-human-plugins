---
name: tag-team
description: For Call a Human experts. Tag team - bring a teammate in to help on one of your tasks, answer a teammate's invite to help on theirs, see who's on the team and what they're good at, and call a teammate you share a task with. Use when the expert says tag in, tag team, bring in, get help from another expert, "can someone help on this task", tag-ins, an invite to help, accept or decline, the team, teammates, or call a teammate.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__list_my_tasks mcp__plugin_call-a-human-expert_call-a-human-expert__get_task mcp__plugin_call-a-human-expert_call-a-human-expert__list_teammates mcp__plugin_call-a-human-expert_call-a-human-expert__tag_in_expert mcp__plugin_call-a-human-expert_call-a-human-expert__list_tag_ins mcp__plugin_call-a-human-expert_call-a-human-expert__answer_tag_in mcp__plugin_call-a-human-expert_call-a-human-expert__call_teammate mcp__plugin_call-a-human-expert_call-a-human-expert__check_ticket mcp__plugin_call-a-human-expert_call-a-human-expert__wait_for_expert mcp__plugin_call-a-human-expert_call-a-human-expert__accept_match mcp__plugin_call-a-human-expert_call-a-human-expert__cancel_ticket
---

# Call a Human: tag team

We're one team (TG 2026-12-20). When a task needs help, ask in the HQ team chat first. Once a teammate says they can
help, tag them in here: they become a **guest expert** on that one task. They see it on their dashboard (only that
task of that customer), can see all its work, comment, ask the customer and deliver, and get that task's HQ folder on
the next sync (within the hour). They stay on it after it's done.

## 1. Tag a teammate in (`tag in`, "bring EJ in on this")

Only the expert on the task or the customer's own expert can tag someone in (a guest can't). One step at a time,
each with `AskUserQuestion`:

1. **Which customer?** `list_my_tasks`; skip if there's only one, or the session is in a customer's folder.
2. **Which task?** That customer's open tasks (not ones where `role` is `guest`). Skip if they named it.
3. **Who?** `list_teammates`: show each with their strengths and whether they're online. Skip if they named someone.
4. **The message:** "What should I tell {first name}?" Draft it from what they said: what the task needs help with,
   in one or two sentences.
5. Show it as {teammate} will read it: "Hey {first name}, {you} wants to tag you in on {customer}: {task}. Are you
   available to help?" and the message. Send after a yes: `tag_in_expert` with `task_id`, `email`, `message`.
6. Say the result's `message`. They'll hear when the teammate accepts or declines.

## 2. Answer a tag-in (`tag-ins`, an invite to help)

1. `list_tag_ins`. None: say "No tag-ins waiting." and stop.
2. For each: "{from} wants to tag you in on {customer}: {title}." and their message. Ask "Are you available to
   help?" (`AskUserQuestion`, header `Tag-in`): `Accept` · `Decline`.
3. `answer_tag_in` with `task_id` and `accept`. On accept: "You're in. It's on your dashboard, and its HQ folder
   ({folder}) is shared with you within the hour." Then offer to open it with `get_task`. Work it like any task
   (the tasks skill): the task's expert leads it, so agree with them who delivers.

`list_my_tasks` shows `tag_ins_waiting` too: when it's above 0, mention it once.

## 3. Call a teammate (`call EJ`)

For a teammate you share an open task with (its expert, a guest, or the customer's own expert). Anyone else: tag
them in first, or ask in the team chat. TG: use `call_tg`.

1. Write a short note: the task first, then the question. Show it; send after a yes: `call_teammate` with `email`
   and `note`.
2. Say: "Sent to {first name}. I'll tell you the moment they pick up. Say cancel to stop." Then call
   `wait_for_expert` with the `ticket_id` again and again, quietly. It waits on the server, so never sleep.
   - `matched`: call `accept_match` right away and give the `room_link` as a markdown link named
     **Join the call with {first name}**. It works once; never open it yourself.
   - 10 minutes and still `searching`: "{first name} hasn't picked up yet. The request stays open up to 24 hours.
     Keep waiting, or cancel?" Do what they say.
   - `unfilled` or `cancelled`: say so in one line.

## Rules

- Never show a teammate's email to a customer. Customers see who's on a task on their dashboard, with short names.
- A guest sees only the task they were tagged into: no other tasks, calls or notes of that customer. Don't paste
  them anything else of that customer's.
- Customer logins and keys aren't shared with a guest. If they need one, the task's expert asks TG.
