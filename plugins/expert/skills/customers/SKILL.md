---
name: customers
description: For Call a Human experts. See your pool of customers - who is on a paid plan, how many you have - and each customer's open tasks. Use when an expert asks about their customers, their pool, or open tasks.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_customers mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_pay mcp__plugin_call-a-human-expert_call-a-human-expert__get_customer_profile mcp__plugin_call-a-human-expert_call-a-human-expert__request_access mcp__plugin_call-a-human-expert_call-a-human-expert__list_access_requests mcp__plugin_call-a-human-expert_call-a-human-expert__cancel_access_request mcp__plugin_call-a-human-expert_call-a-human-expert__confirm_expert_seat mcp__plugin_call-a-human-expert_call-a-human-expert__list_expert_seats
---

# Call a Human: my customers

Call `get_my_customers` (from the `call-a-human-expert` connection).

Show it short:

`/call-a-human-expert` · customers · {n}

Show only the count. Never show a maximum or a cap.

One line per customer: **name**, "paid plan" or "free first call only", their `invite_address` ("invite me as
…"), then its open tasks as sub-items: title, stage (pending, in progress, review), due date if any, and "yours"
when it is theirs.

No customers yet: "No customers yet. Take a new customer's free first call (they show up in
`/call-a-human-expert:start requests`) and they join your pool."

After the list, offer: the customer's profile and past calls (`get_customer_profile` needs a `call_id` or
`ticket_id`, so follow `call-a-human-expert:take-calls` with "my calls"), or pay (follow `call-a-human-expert:payouts`).

## Access to a customer's tools and keys

Never ask a customer for a password, key or token on a call, in a comment, a note, an email or this chat. Ask with
`request_access` instead (team, kind, name, why): they get one email and a secure page, and you hear when it's
there. Show the request to the expert and get a yes before sending it.

- A tool that invites people (GitHub, Stripe, Google Cloud, Cloudflare, Vercel, HubSpot): kind `seat`. The customer
  invites you with your own login at your `invite_address` (GitHub by your username, set with your profile). When
  the invite arrives and works, record it with `confirm_expert_seat`.
- Anything else: `api_key`, `login` or `mcp`. It lands in the team's vault.
- `list_access_requests` shows yours, open and answered; `cancel_access_request` withdraws one you no longer need.
- Give customers your `invite_address` for that team, never your own email.

Always say customers, never clients. Customer details stay in this chat.
