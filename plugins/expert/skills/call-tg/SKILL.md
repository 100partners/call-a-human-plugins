---
name: call-tg
description: For Call a Human experts. Ask TG, the owner, for a live call when you need help, are stuck with a customer, or have a question. Use when the person types /call-a-human-expert:call-tg, or, as an expert, asks to talk to TG, get on a call with TG, or get help from the owner.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__call_tg mcp__plugin_call-a-human-expert_call-a-human-expert__check_ticket mcp__plugin_call-a-human-expert_call-a-human-expert__wait_for_expert mcp__plugin_call-a-human-expert_call-a-human-expert__accept_match mcp__plugin_call-a-human-expert_call-a-human-expert__cancel_ticket Bash(sleep 5 && date -u +%FT%TZ)
---

# Call a Human: call TG

1. Ask what they need help with, if they haven't said. Write a short note TG can read in a few seconds: the
   question first, then the customer (first name only) or task if it's about one. No customer data beyond that.
2. Show the note and ask "Send this to TG?" Send only after a yes: `call_tg` with `note`.
3. `sent_to_camila` true (TG isn't taking calls): say its `message` in one line and stop. Nothing else to do.
4. Otherwise say: "Sent to TG. I'll tell you the moment TG picks up. Say cancel to stop." Then call
   `wait_for_expert` with the `ticket_id` again and again, quietly. It waits on the server, so never sleep.
   - `matched`: call `accept_match` right away (they asked for this call) and give the `room_link` as a markdown
     link named **Join the call with TG**. It works once; never open it yourself.
   - 10 minutes and still `searching`: "TG hasn't picked up yet. The request stays open up to 24 hours, and TG
     gets an alert. Keep waiting, or cancel?" Do what they say.
   - `unfilled` or `cancelled`: say so in one line.

Something urgent with a customer on a live call right now? Say so in the note's first words: "Urgent:".
