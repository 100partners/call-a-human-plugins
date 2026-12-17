---
name: time-off
description: For Call a Human experts. Take time off or step away while traveling, so your customers' calls and tasks go to another expert, and come back. Use when the person types /call-a-human-expert:time-off, or, as an expert, says they're traveling, taking a day off, on vacation, or back.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__set_availability mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_profile mcp__plugin_call-a-human-expert_call-a-human-expert__contact_support
---

# Call a Human: time off

1. Ask when they're away: from now for how long, or until they switch back. Work out the hours (at most 720, 30
   days).
2. Confirm in one line: "Step away for {n} hours, until {day and time}? Your customers' calls and tasks go to
   another expert meanwhile."
3. On yes: `set_availability` with `taking_calls` false and `away_hours`. Say what it answered.
4. More than a day away: offer to tell the Call a Human team with `contact_support` (topic account), naming the
   dates, so cover is planned. Show the message first and send it on their yes.

Back early: `set_availability` with `taking_calls` true. Customers, never clients.
