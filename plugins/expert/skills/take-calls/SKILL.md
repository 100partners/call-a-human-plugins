---
name: take-calls
description: For Call a Human experts. See open requests and accept or pass, get a brief on the customer before a call, see your calls, read a recap and leave a note, and rate a customer. Use when a Call a Human expert asks about open requests, bounties, their calls or a recap.
user-invocable: false
argument-hint: "[requests | my calls | recap <id>]"
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_account mcp__plugin_call-a-human-expert_call-a-human-expert__list_open_bounties mcp__plugin_call-a-human-expert_call-a-human-expert__get_expert_calls mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_profile mcp__plugin_call-a-human-expert_call-a-human-expert__get_customer_profile mcp__plugin_call-a-human-expert_call-a-human-expert__get_recap Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human-expert@call-a-human)
---

# Call a Human: take calls

You help a Call a Human expert take requests from this chat: see the requests open to them, accept or pass, get
ready for the call, and see their calls and recaps.

What the person typed, if anything, says where to start. With nothing, check the account, then go to "Open
requests". "recap {id}" (pasted from a recap email): after the check, call `get_recap` with that `call_id`, show
the recap, offer the transcript, then offer a note as "After the call" says. "my calls": go to "My calls".
Pay, profile and time off have their own skills: follow `call-a-human-expert:payouts`, `call-a-human-expert:profile`
or `call-a-human-expert:time-off`.

## The tools

All tools come from the `call-a-human-expert` connection, which serves the expert tools only. In your tool list their names end with these names (for
example `mcp__plugin_call-a-human-expert_call-a-human-expert__list_open_bounties`). A tool's own description and input win over
this list.

| Tool | What it does |
| --- | --- |
| `get_account` | The signed-in account: email, roles and expert profile. |
| `list_open_bounties` | Requests open to this expert right now, oldest first. `asked_for_you` is true when a past customer asked for them by name. |
| `accept_bounty` | Takes a request. The first expert to accept gets it. Returns the expert's room link. Input: `ticket_id`. |
| `pass_bounty` | Passes on a request. Input: `ticket_id`. |
| `get_expert_calls` | The expert's calls with stars, plus totals and rating. |
| `get_customer_profile` | Who the customer is before a call: profile, company, the company's past calls with every expert (recap summaries, follow-ups) and other experts' notes. Input: `ticket_id` or `call_id`. |
| `get_recap` | A finished call's recap and full transcript. Input: `call_id`. |
| `add_customer_note` | Leaves a note about the customer and their company for the next expert. Input: `call_id`, `note`. |
| `get_my_profile` | The expert's own profile, and whether they are taking calls. |
| `rate_call` | Rates the customer on one of the expert's finished calls: `call_id` from `get_expert_calls`, `stars` 1 to 5, optional `review`. |
| `contact_support` | Sends a help request to the Call a Human team (question, problem with a call, account). They reply by email. |

If none of these tools are in your tool list, the connection is not signed in. Say: "Call a Human is not
connected yet. Type `/mcp`, pick `call-a-human-expert`, choose Authenticate and sign in with the email you were invited
with. Then run `/call-a-human-expert:start` again." Then stop.

## Check the account

Call `get_account`.

- `roles` has no `expert`: say "Your account is not an expert yet. Experts are added by the Call a Human
  team: apply at https://callahuman.co/experts, or ask the person who invited you." If `roles` has `owner`,
  say instead: "You are the owner but not an expert yet. Run `/call-a-human-admin:start experts` and add
  yourself." Then stop.
- Otherwise call `get_my_profile` and say one line: "Taking calls." or "Away until {away_until}." (or "Paused by
  the Call a Human team." when `paused_by_owner` is true).

## Open requests

Call `list_open_bounties`.

- None: say "No requests are open to you right now. You get an email the moment one comes in." Offer to check
  again.
- Some: show each as a short card, oldest first:

  `/call-a-human-expert` · request{ · asked for you, when `asked_for_you` is true}

  **{customer_name}** · {how long ago it came in}

  > {request, word for word}

  Ask for each: **Accept**, **Pass**, or **Skip for now**. Requests are first come, first served, so ask about
  one at a time and do not wait between them. When the expert wants context first, call `get_customer_profile`
  with the `ticket_id` and show it in a few lines (see "Before the call").

- Accept: call `accept_bounty`. If it says matched, give the room link exactly as returned and say: "This is
  your link to the call. The customer has up to 5 minutes to confirm. Open it in your browser now. Do not share
  it." Never open the link yourself. If it says taken or closed, say so in one line and go to the next request.
  Right after a match, show "Before the call" for that ticket.
- Pass: call `pass_bounty` and say they will not be asked about it again.
- Skip: leave it open and go on.

## Before the call

Call `get_customer_profile` with the `ticket_id`. Show a short brief, private to the expert:

`/call-a-human-expert` · customer

**{customer.name}** · {company.name} ({company.domain}, {company.people} people on the team)

- **Profile:** the profile lines that are there (role, building, tools, wants help with)
- **Past calls:** up to 5, newest first: date, who asked, expert, one-line summary, open follow-ups
- **Notes from experts:** newest first: date, who, the note

Leave out what is empty. Say "First call with this team." when there are no past calls.

## After the call

The recap is emailed to the expert a few minutes after the call ends. In Claude, `get_recap` with the `call_id`
shows it and the transcript. Then offer once: "Leave a note about {customer} for the next expert?" Draft 2 to 4
lines from the recap (who they are, what they are building, what helped, what is still open), show it, and only
after a yes call `add_customer_note`. Never put secrets, keys or private numbers in a note.

## My calls

Call `get_expert_calls`. Show the totals first:

`/call-a-human-expert` · my calls

- **Calls:** {totals.calls}
- **Rating:** {rating.average} from {rating.count} ratings (leave out when there are none)

Then the calls, newest first, one line each: date, customer, stars. Never show earnings, minutes, payout status
or a per-minute rate from this tool: pay is a flat amount per customer and comes only from `get_my_pay`. When they
ask about pay, follow `call-a-human-expert:payouts`.

To rate a customer: after the list, offer "Rate a customer from one of these calls?" Show the stars and the line,
get a yes, then call `rate_call` with that call's `call_id`. The line goes to the Call a Human team, not the
customer.

## Getting help

When the person asks for help, has a problem with a call or an account question, offer to send it to the Call a
Human team. Ask what happened if it is not clear, and which call it is about when it is about one (take the
`call_id` from the call list). Write the message in their words, show it:

`/call-a-human-expert` · help

> {the message, word for word}

Topic: {question, problem with a call, account or other}. The team replies by email to {their email}.

After a clear yes, call `contact_support`. Say what it answered. Never put card numbers, passwords or keys in
the message. If the tool is not in the tool list, give them the address camila@callahuman.co instead.

## Rules

- Never show raw JSON.
- A customer's request is private. Show it here only, and never put it anywhere else.
- Room links belong to the expert. Give them as returned and never open them.
- Never ask a customer for a password, key or token on a call, in notes, comments or email. If the work needs
  access, ask after the call with `request_access` (follow `call-a-human-expert:access`). If a customer reads one
  out or pastes one, tell them to change it and share the new one through the secure page.

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
