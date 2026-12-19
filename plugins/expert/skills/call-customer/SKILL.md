---
name: call-customer
description: For Call a Human experts. Call one of your own customers now, to call back after a missed call, follow up, or ask them something. Use when an expert asks to call a customer, call someone back, or get a customer on a call.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__call_customer mcp__plugin_call-a-human-expert_call-a-human-expert__check_ticket mcp__plugin_call-a-human-expert_call-a-human-expert__cancel_ticket
---

# Call a Human: call a customer

You can call anyone on the teams you're the expert for. Nobody else.

1. Get the person's email and what the call is about, if they haven't said. Write the note as one line the customer
   reads in the email: the reason first, plainly ("Following up on the Zapier routing fix").
2. Show the note and the email and ask "Call them now?" Call only after a yes: `call_customer` with `email` and `note`.
3. Give `room_link` at once as a markdown link named **Open your room** and say: "They got an email with a Join
   button. Wait in the room; if they don't join in 10 minutes it closes and they get a short sorry-we-missed-you
   note." The link works once; never open it yourself.
4. A refusal (not your customer, a call already open, 3 calls today, they have their own request open): say its
   message in one line.

One open call at a time. Recording, recap and pay work as on any call.
