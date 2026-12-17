---
name: customers
description: For Call a Human experts. See your pool of customers - who is on a paid plan, how many you have of the maximum - and each customer's open tasks. Use when the person types /call-a-human-expert:customers, or, as an expert, asks about their customers, their pool, or open tasks.
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_customers mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_pay mcp__plugin_call-a-human-expert_call-a-human-expert__get_customer_profile
---

# Call a Human: my customers

Call `get_my_customers` (from the `call-a-human-expert` connection).

Show it short:

`/call-a-human-expert` · customers · {n} of {max_customers}

One line per customer: **name**, "paid plan" or "free first call only", then its open tasks as sub-items: title,
stage (pending, in progress, review), due date if any, and "yours" when it is theirs.

No customers yet: "No customers yet. Take a new customer's free first call (they show up in
`/call-a-human-expert:take-calls`) and they join your pool."

After the list, offer: the customer's profile and past calls (`get_customer_profile` needs a `call_id` or
`ticket_id`, so point them to `/call-a-human-expert:take-calls my calls`), or pay (`get_my_pay`, paid customers
at the monthly rate, paid on the 1st and 15th).

Always say customers, never clients. Customer details stay in this chat.
