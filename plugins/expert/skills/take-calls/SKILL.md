---
name: take-calls
description: For Call a Human experts. Get set up to be paid, see open requests and accept or pass, see your calls and earnings, edit your profile, step away from requests, and rate customers. Use when the person types /call-a-human-expert:take-calls, or, as a Call a Human expert, asks about open requests, bounties, their calls, earnings or payouts.
user-invocable: false
argument-hint: "[requests | pay | earnings | profile | away | back]"
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_account mcp__plugin_call-a-human-expert_call-a-human-expert__list_open_bounties mcp__plugin_call-a-human-expert_call-a-human-expert__get_expert_calls mcp__plugin_call-a-human-expert_call-a-human-expert__get_payout_link mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_pay mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_profile mcp__plugin_call-a-human-expert_call-a-human-expert__get_customer_profile mcp__plugin_call-a-human-expert_call-a-human-expert__get_recap Bash(sleep 5)
---

# Call a Human: take calls

You help a Call a Human expert take calls from this chat: finish payout setup, see the requests open to them,
accept or pass, and see their calls and earnings.

What the person typed after the command, if anything, says where to start. With nothing, start at step 1.
"recap {id}" (pasted from a recap email): after step 1, call `get_recap` with that `call_id`, show
the recap, offer the transcript, then offer a note as "After the call" says. "my calls": go to "My calls and earnings".

## The tools

All tools come from the `call-a-human-expert` connection, which serves the expert tools only. In your tool list their names end with these names (for
example `mcp__plugin_call-a-human-expert_call-a-human-expert__list_open_bounties`). A tool's own description and input win over
this list.

| Tool | What it does |
| --- | --- |
| `get_account` | The signed-in account: email, roles and expert profile. |
| `get_payout_link` | The expert's private payout link (one hour), whether payouts are ready, and any held shares. |
| `list_open_bounties` | Requests open to this expert right now, oldest first. `asked_for_you` is true when a past customer asked for them by name. |
| `accept_bounty` | Takes a request. The first expert to accept gets it. Returns the expert's room link. Input: `ticket_id`. |
| `pass_bounty` | Passes on a request. Input: `ticket_id`. |
| `get_expert_calls` | The expert's calls with earnings, payout status and stars, plus totals and rating. |
| `get_customer_profile` | Who the customer is before a call: profile, company, the company's past calls with every expert (recap summaries, follow-ups) and other experts' notes. Input: `ticket_id` or `call_id`. |
| `get_recap` | A finished call's recap and full transcript. Input: `call_id`. |
| `add_customer_note` | Leaves a note about the customer and their company for the next expert. Input: `call_id`, `note`. |
| `get_my_pay` | Team plans: the expert's logged minutes and pay per pay period (paid on the 1st and 15th), and whether each was paid. |
| `get_my_profile` | The expert's own profile as customers see it, the phone, and whether they are taking calls. |
| `update_my_profile` | Changes name, topics, bio, phone or links. Only the fields given change. |
| `set_availability` | `taking_calls` false steps away (for `away_hours`, or until switched back); true comes back. |
| `rate_call` | Rates the customer on one of the expert's finished calls: `call_id` from `get_expert_calls`, `stars` 1 to 5, optional `review`. |
| `contact_support` | Sends a help request to the Call a Human team (question, problem with a call, billing, account). They reply by email. |

If none of these tools are in your tool list, the connection is not signed in. Say: "Call a Human is not
connected yet. Type `/mcp`, pick `call-a-human-expert`, choose Authenticate and sign in with the email you were invited
with. Then run `/call-a-human-expert:take-calls` again." Then stop.

## Step 1: check the account

Call `get_account`.

- `roles` has no `expert`: say "Your account is not an expert yet. Experts are added by the Call a Human
  team: apply at https://callahuman.co/experts, or ask the person who invited you." If `roles` has `owner`,
  say instead: "You are the owner but not an expert yet. Run `/call-a-human-admin:admin`, choose Experts, and add
  yourself." Then stop.
- Otherwise go to step 2.

## Step 2: payouts

Call `get_payout_link`.

- It answers that no payout setup is needed (Call a Human experts on the team are paid directly): say nothing
  about payouts, leave **Payout dashboard** out of the menu, and go straight to step 3. In this case "My calls
  and earnings" uses `get_my_pay` for the money (below).
- `payouts_ready` is false: this is onboarding. Say: "Requests reach you only once this is done: set up where you get paid. It
  takes about five minutes on Stripe: your bank or debit card, and an ID check. Stripe holds these details,
  not Call a Human." Give the link as a markdown link with the text **Set up payouts**, exactly as returned,
  and say it works for one hour. Never open it yourself. If `held_cents` is more than 0, add: "{held_calls}
  paid calls ({held} in all) are waiting for you and are sent as soon as setup is done." Ask them to say
  **done** when they finish, then call `get_payout_link` again to confirm.
- `payouts_ready` is true: say one line: "Payouts are set up. After each paid call your share is sent to your
  Stripe account." Keep the link for the menu.

## Step 3: the menu

`/call-a-human` · expert

1. **Open requests**: requests you can take now
2. **My customers, calls and pay**, and rate a customer
3. **Payout dashboard**: balance, payouts and Instant Payouts on Stripe
4. **My profile**: what customers see, and changing it
5. **Step away / come back**: turn new requests off for a while, or back on
6. **Get help**: a question or a problem, sent to the Call a Human team

Before the menu, call `get_my_profile` and add one line on top: "Taking calls." or "Away until {away_until}." (or
"Paused by the Call a Human team." when `paused_by_owner` is true).

Ask which (use `AskUserQuestion` when it is in your tool list, header `Expert`, otherwise a typed line).

## Open requests

Call `list_open_bounties`.

- None: say "No requests are open to you right now. You get an email the moment one comes in." Offer to check
  again.
- Some: show each as a short card, oldest first:

  `/call-a-human` · request{ · asked for you, when `asked_for_you` is true}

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

`/call-a-human` · customer

**{customer.name}** · {company.name} ({company.domain}, {company.people} people on the team)

- **Profile:** the profile lines that are there (role, building, tools, wants help with)
- **Past calls:** up to 5, newest first: date, who asked, expert, minutes, one-line summary, open follow-ups
- **Notes from experts:** newest first: date, who, the note

Leave out what is empty. Say "First call with this team." when there are no past calls.

## After the call

The recap is emailed to the expert a few minutes after the call ends. In Claude, `get_recap` with the `call_id`
shows it and the transcript. Then offer once: "Leave a note about {customer} for the next expert?" Draft 2 to 4
lines from the recap (who they are, what they are building, what helped, what is still open), show it, and only
after a yes call `add_customer_note`. Never put secrets, keys or private numbers in a note.

## My calls and earnings

Call `get_expert_calls`. Show the totals first, money in dollars:

`/call-a-human` · earnings

- **Calls:** {totals.calls} · {totals.minutes} minutes
- **Earned:** {earned} · {paid_out} sent to Stripe · {held} held until payout setup is done
- **Rating:** {rating.average} from {rating.count} ratings (leave out when there are none)

Then the calls, newest first, one line each: date, customer, minutes, earned, payout status. A declined
charge earns nothing, so say so plainly when a call shows 0.

When there is no payout setup (team experts), the money comes from `get_my_pay` instead. "pay" typed after the
command means this section.

- `per_customer_month` not null (experts paid per customer, the usual case): first one line, "**{customers} paying
  customers** at {per_customer_month} a month each. This period: {customer_pay_this_period}, paid on {payday}." Then
  "Take a new customer's free first call and they become yours, up to 10." when they have fewer than 10. Calls and
  minutes are listed for the record only: pay does not depend on them, and covering another expert's customer is
  part of the role.
- Otherwise (older per-minute pay): one line per period, newest first: dates, calls, minutes, pay, and "paid" or
  "paid on {payday}".

Leave out the Stripe and held lines and the earned column from `get_expert_calls`.

To rate a customer: after the list, offer "Rate a customer from one of these calls?" Show the stars and the line,
get a yes, then call `rate_call` with that call's `call_id`. The line goes to the Call a Human team, not the
customer.

## My profile

Call `get_my_profile` and show it as a card:

`/call-a-human` · my profile

**{name}** · {topics, separated by commas}

- **Bio:** {bio}
- **Links:** {linkedin_url} · {website_url}
- **Photo:** {photo_url}
- **Phone (for request texts, never shown to customers):** {phone}

Ask what to change. Build the change, show the whole card again with it, and after a yes call
`update_my_profile` with only the changed fields. Topics come from a fixed list: if one they ask for is not on
it, show the list from the tool's input and ask them to pick.

## Step away / come back

- Away: ask "For how long? A number of hours, or until you switch back." Then call `set_availability` with
  `taking_calls` false and `away_hours` when they gave hours. Say what it answered. Requests already accepted
  are not affected.
- Back: call `set_availability` with `taking_calls` true and say what it answered.
- If `paused_by_owner` is true, say the Call a Human team paused them and only they can resume it.

## Getting help

When the person asks for help, has a problem with a call, a billing question or wants a refund, offer to send
it to the Call a Human team. Ask what happened if it is not clear, and which call it is about when it is about
one (take the `call_id` from the call list). Write the message in their words, show it:

`/call-a-human` · help

> {the message, word for word}

Topic: {question, problem with a call, billing, account or other}. The team replies by email to {their email}.

After a clear yes, call `contact_support`. Say what it answered. Never put card numbers, passwords or keys in
the message. If the tool is not in the tool list, give them the address camila@callahuman.co instead.

## Payout dashboard

Call `get_payout_link` and give the link as **Open your payout dashboard**, exactly as returned, working for one
hour. Never open it yourself.

## Rules

- Never show raw JSON. Money in dollars ($18.75), never cents.
- A customer's request is private. Show it here only, and never put it anywhere else.
- Room and payout links belong to the expert. Give them as returned and never open them.
