---
name: payouts
description: For Call a Human experts. Your pay per customer you manage, your next payout date and amount, this month, and past pay periods. Use when the person types /call-a-human-expert:payouts, or, as an expert, asks about payouts, pay, earnings, when they get paid, or how much they've made.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_pay
---

# Call a Human: payouts

Call `get_my_pay` (from the `call-a-human-expert` connection). Show it short, money in dollars, never hours,
minutes or calls (TG 2026-12-17: pay is flat, per customer):

`/call-a-human-expert` · payouts

**{per_customer_month} a month for each paying customer you manage**

One line per customer in `customers`: **{name}** · {this_period} this period (add "for {days_this_period} days"
when it's less than the whole period; add "no longer on a plan" when `paying_now` is false). No customers yet:
"No paying customers yet. Each one adds {per_customer_month} a month."

- **Next payout:** {next_payout.date as a plain date, e.g. Jan 1} · {next_payout.amount} (when `final` is false
  add "if nothing changes before {current_period.end as a plain date}")
- **This month:** {this_month}
- **Not paid yet from earlier:** {unpaid_earlier} (only when it isn't null; say TG has been told)

Then, when they ask for more, the last few `periods`: dates, customers, pay, paid or not.

How pay works, in one line when they ask: each paying customer you manage is {per_customer_month} a month, paid
half on the 15th (for the 1st to the 14th) and half on the 1st (for the 15th to the month's end), by ACH or wire.
A customer who starts, stops or moves partway through a period counts for the days they were yours. A customer
who only had their free first call isn't paid yet.

Bank details changed? Say: "Reply to Camila's email or use `/call-a-human-expert:start` to call TG, and you'll get new secure links." Never take bank numbers in chat.
