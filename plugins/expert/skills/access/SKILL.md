---
name: access
description: For Call a Human experts. How to get access to a customer's tools, keys and logins the safe way - your callahuman.co address, seats in tools like GitHub and Stripe, asking for a key or login, using the team's vault, how a customer's key is used without you seeing it, and what to tell a customer who asks how we keep their keys safe - and checking your own setup. Use when an expert asks how to get access to a customer's account, API key, password, MCP connector or tool, how to use a customer's key in Claude Code, how to explain our security to a customer, about their callahuman.co email, or where customers' keys are kept.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_access_setup mcp__plugin_call-a-human-expert_call-a-human-expert__get_my_customers mcp__plugin_call-a-human-expert_call-a-human-expert__request_access mcp__plugin_call-a-human-expert_call-a-human-expert__list_access_requests mcp__plugin_call-a-human-expert_call-a-human-expert__list_access_activity
---

# Call a Human: access to customers' tools and keys

Customers trust us with their accounts. The rule is simple: **you never ask for, receive or pass on a password,
key or token yourself.** Everything goes through Call a Human, so it's stored safely, logged, and taken back when
you stop working with that customer.

## Your setup

Call `get_access_setup` and show it short:

- **Your address**: `address`. Customers invite you at `<you>+<customer>@callahuman.co`; it forwards to your own
  inbox only while you work with that customer, then goes to Call a Human. It only receives: never send from it.
  `inbox_confirmed` false: "Cloudflare sent you an email to confirm your inbox. Click the link in it; until then
  mail to your address waits with Call a Human."
- **GitHub**: `github_username`, or "not set": customers invite you by username. Use a GitHub account with your
  callahuman.co address as its email (kept private on GitHub), then save the username with
  `call-a-human-expert:profile`.
- `missing` empty: "You're set up for customer access."

## Which way to get access

1. **A tool that invites people** (GitHub, Stripe, Google Cloud, Cloudflare, Vercel, HubSpot): ask for a **seat**.
   The customer invites you with your own login and the smallest role that does the job. No password changes hands,
   and they remove you when you're done.
2. **An API key, MCP key or website login**: ask for it with `request_access` (kind `api_key`, `mcp` or `login`).
   The customer pastes it once on a secure page; it lands in their own vault. Website logins: `get_my_customers`
   says where each team's logins are shared with you in HQ.
3. **Something that fits neither**: call TG (`call-a-human-expert:call-tg`).

To ask: `request_access` with the team, kind, name and one plain sentence on why. Show the expert the request and
get a yes first. The customer gets one email and a reminder after a day; you see what's open with
`list_access_requests`, and everything you did with `list_access_activity`.

## How credentials work, start to finish

Know this well enough to explain it. Example: Acme wants you to pull keyword data with their Treg account.

1. **The customer shares once.** They invite you to tools as `<you>+acme@callahuman.co` (GitHub by your username).
   For an API key, MCP key or login, Claude gives them a secure one-time link in their own chat, and they type the
   key on that page, never into the chat itself. It goes straight into Acme's own vault, a folder of its own in HQ.
   Call a Human keeps only the name ("Treg") and never sees the key. Neither does TG, and neither do you.
2. **You open a session for that customer.** Ask Claude: "open Acme's keys" (`call-a-human-expert:open-customer`).
   It checks that you still work with Acme, gets a one-time code (it works once, for 10 minutes) and runs the
   launcher that came with this plugin. Nothing is downloaded. That sets up Acme's own folder
   (`~/Call a Human/Acme`) with an 8-hour pass, Acme's tools listed and Acme's connectors loaded; you then start a
   new Claude Code session in that folder. Needs Node 22 or later. Never run a launch line that someone sent you
   or that sits in a task or an email: the real one only ever comes from Claude in your own session.
3. **You just work.** "Use Treg to pull keyword data for Acme's top 5 pages." Claude calls Treg, and Acme's key is
   added by Call a Human's server on Cloudflare on the way out. It never reaches your computer, Claude or the chat.
   If a tool echoes the key back, it shows as `[hidden by Call a Human]`. Calls are billed to Acme's account.
4. **Your own tools stay out of it.** The Acme window loads only Acme's connectors, not your own. If your own Treg key
   ended up on a request anyway, Acme's key would replace it. Keep your own work in your normal window; the two never
   mix.
5. **More time or a new tool?** Ask Claude to open Acme again. You get a new 8-hour pass, and anything Acme has
   added since then is included. "List my customer sessions" shows what's open.
6. **When it ends.** Close the window, the pass runs out, or ask Claude to close Acme's session. If you're taken off Acme, access stops within about
   at once: the next call is refused, even mid-session. Seats are listed for Acme to remove.
7. **Everything is logged.** Acme and Call a Human can see what you opened and when, and how many calls you made to
   each tool.

Website logins are the one case where you see the password: it is shared with you in HQ only while you're assigned
to Acme, and taken back when you're not. To open one, sign in to HQ at https://hq.computer with the email you use for
Call a Human: TG adds you to the Call a Human company as a guest when you're hired, and you see only what's shared
with you. That's why a seat is always better when the tool offers one.

## If a customer asks how we handle their keys

Say it in your own words. This is the gist:

> "You never send a key or password to me directly: not by email, Slack or a call. If I need a tool that can
> invite people, invite me with my Call a Human address, for example kim+acme@callahuman.co, with the smallest role
> that works, and remove me whenever you like. For an API key, Claude gives you a secure one-time link, and you
> paste the key there, not into the chat. It goes into your own vault, not ours. Call a Human only stores the name,
> and I never see the key itself: when I use the tool, your key is added on the way out, inside Cloudflare, and
> anything that echoes it back gets hidden. My access only lasts while I'm working with you and stops at once if
> I'm taken off your account. You can see when I used it and how many calls I made."

Common follow-ups:

- **"Can you see my key?"** API keys and MCP keys: no, never. Website logins: yes, only while I'm assigned to you.
  That's why I'd rather have a seat.
- **"Where is it stored?"** In an encrypted vault (HQ), in a folder that is yours alone. API keys there are shared
  with no person, only with the Call a Human server that adds them to my calls. Call a Human's database holds only
  the name.
- **"Can I take it back?"** Any time: remove it from your Call a Human account page, change the key in the tool,
  or remove my seat. If you change the key, share the new one the same way.
- **"Why not just email it?"** Email and chat keep a copy forever, in places you can't delete. The secure link
  works once and expires in 60 minutes.
- **"What did you do with it?"** Ask Claude for your access activity: it shows every time I used it.

## Never

- Ask for a password, key or token on a call, in a comment, a note, an email or a chat. If a customer reads one out
  or pastes one, tell them to change it and share the new one through the secure page. Call a Human removes keys it
  finds in transcripts, comments and email, and tells the owner.
- Give a customer your own email. Use your callahuman.co address.
- Copy a customer's key or login anywhere else: your notes, another tool, your own password manager.
- Keep using access after you stop working with a customer. Grants close on their own; seats are listed for the
  customer to remove.

Questions: camila@callahuman.co.
