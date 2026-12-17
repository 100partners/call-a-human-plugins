---
name: payouts
description: For Call a Human experts. What you've earned this month so far, your next payout date and amount, and past pay periods. Use when the person types /call-a-human-expert:payouts, or, as an expert, asks about payouts, pay, earnings, when they get paid, or how much they've made.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_pay
---

# Call a Human: payouts

Call `get_my_pay` (from the `call-a-human-expert` connection). Show it short, money in dollars:

`/call-a-human-expert` · payouts

- **This month so far:** {month_to_date}
- **Next payout:** {next_payout.date as a plain date, e.g. Jan 1} · {next_payout.amount_so_far} so far (this pay
  period runs {current_period.start} to {current_period.end}, so it can still grow)
- **Customers on a paid plan:** {customers} × {per_customer_month} a month
- **Not paid yet from earlier:** {unpaid_earlier} (only when it isn't null; say TG has been told)

Then, when they ask for more, the last few `periods`: dates, calls, minutes, pay, paid or not.

How pay works, in one line when they ask: payouts go out by ACH or wire on the 1st (for the 15th to month end)
and the 15th (for the 1st to the 14th). Customer pay counts customers on a paid plan, half the monthly rate per
period; a customer who only had their free first call isn't paid yet.

Bank details changed? Say: "Reply to Camila's email or use `/call-a-human-expert` to call TG, and you'll get new secure links." Never take bank numbers in chat.
