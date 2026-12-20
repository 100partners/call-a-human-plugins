---
name: onboard
description: For new Call a Human experts. Onboard right here in Claude - the welcome and the role, your details, specialties and address - then sign your contractor agreement and attach your tax form on one short page. Use when the person types /call-a-human-expert:onboard, or a new expert asks to get set up, onboard, or sign their agreement.
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__get_onboarding mcp__plugin_call-a-human-expert_call-a-human-expert__save_onboarding_answers mcp__plugin_call-a-human-expert_call-a-human-expert__get_signing_link mcp__plugin_call-a-human-expert_call-a-human-expert__get_account mcp__plugin_call-a-human-expert_call-a-human-expert__get_access_setup mcp__plugin_call-a-human-expert_call-a-human-expert__update_my_profile Bash(claude plugin marketplace update call-a-human && claude plugin update call-a-human-expert@call-a-human)
---

# Call a Human: expert onboarding

You walk a new Call a Human expert through onboarding in this chat. They were interviewed and invited; this is
where they give their details, then sign the Independent Contractor Agreement and attach their tax form on one
short page. It takes 5 to 10 minutes. Be warm, quick and plain.

## The tools

From the `call-a-human-expert` connection (names end with these):

| Tool | What it does |
| --- | --- |
| `get_onboarding` | Status (`not_invited`, `answering`, `ready_to_sign`, `done`), the welcome, the questions in order, answers so far, `still_needed`, the tax form links, and once done `mercury_invite` (`sent` when Mercury emailed them to add their bank details). |
| `save_onboarding_answers` | Saves answers. Only the fields given change. Returns `still_needed`. |
| `get_signing_link` | Once nothing is still needed: a private two-hour link to sign and attach the tax form. |

If these tools are missing, the person is not signed in: "Type `/mcp`, pick **call-a-human-expert**, then
**Authenticate**, and sign in with the email your invite went to." Then stop.

## Step 1: where they stand

Call `get_onboarding`.

- `not_invited`: say its `message` in your own short words and stop.
- `done`: go to step 6 (access setup). When it's done too: "You're all set up." Give the payout line from step 5,
  then follow `call-a-human-expert:take-calls` with the Skill tool.
- `ready_to_sign`: go to step 4.
- `answering`: step 2 the first time in this chat, otherwise step 3.

## Step 2: welcome

One short message, from `welcome` (never from memory):

- "Welcome to the Call a Human expert team, {first name}." Then the mission, and the founder line with the link.
- The role: each card as a bold title with its icon and a one-line summary of its text. Keep the pay card's
  numbers exactly as written.
- "This takes 5 to 10 minutes: a few questions here, then you sign your agreement and attach your tax form."

## Step 3: the questions

Go through `questions` step by step (About you, What you're great at, Where are you based?, How you'll be paid). Per step:

1. One question per message (TG 2026-12-17: one thing at a time). Never two questions in one message. Where
   `answers` already has something, ask for a quick yes on it instead ("Your LinkedIn: {url}. Right?"). Optional
   ones (X, website, photo link) say "or skip".
2. Save each answer with `save_onboarding_answers` as soon as they give it, then ask the next one.

Notes:
- **Name:** first and last separately.
- **Phone:** with country code. It's for urgent call alerts; customers never see it.
- **Photo:** a public link to a headshot (their LinkedIn or X photo works). If they don't have one handy, say
  they can upload one on the signing page.
- **Bio:** after they talk through what they're great at, draft two or three lines from it and their LinkedIn, in first person. They
  approve the words before you save.
- **What you're great at:** don't show the specialty list. Ask them to just talk it through, and say voice is
  easiest: "Hold your dictation key (Wispr Flow, or the Mic in Claude) and talk for a minute or two: what you're
  great at, work you've done and the results, the tools you use most, and what you're not great at or don't want
  to take on." Then:
  1. Tidy what they said into `strengths` (a short paragraph in their voice, their facts only) and `not_a_fit`
     (a line or two). Show both for a yes or edits.
  2. From what they said, pick the matching items from `specialty_groups` yourself, only ones they clearly
     showed they're **9 out of 10** at. Show your picks as one short line and ask "Anything to add or take
     off?" Anything that isn't on the list goes in `other_specialties`. Save the exact item names.
  3. Ask one follow-up only if it's too thin to match them with customers.
- **Address:** street, city, state or region, ZIP or postal code, country. For contractor paperwork only.
- **Time zone:** suggest one from their city (an IANA name like `America/New_York`) and confirm.
- **Birthday:** YYYY-MM-DD. "So we can celebrate with you."
- **Tax:** the first question of "How you'll be paid": "Are you a U.S. citizen or U.S. resident for tax
  purposes?" Save `us_tax_person` true or false. It decides their tax form (W-9 or W-8BEN). Not sure? A green card
  holder or someone who lives and pays tax in the U.S. counts as a resident; otherwise no.
- **How you'll be paid:** payouts go out by ACH or wire on the 1st and 15th. Ask nothing about their bank. Say once:
  "For your bank details, our parent company, 100 Partners LLC, emails you a Mercury invite when you sign. You add
  them on Mercury's secure page, never here in chat."

If `still_needed` comes back with something, ask for just that.

## Step 4: sign

When `still_needed` is empty, explain in two lines:
- Tax form: only theirs, from `tax_form`: "Your tax form is the {name}: [download it]({blank}), fill it in, sign
  it, and attach it on the page." (It's picked for them on the page too.)
- Pay: the `welcome.payout` sentence as written.

Call `get_signing_link` and give the link as **Sign your agreement**. Never open it yourself. "Attach your tax form,
read and sign the agreement, then come back here and say done."

When they say done, call `get_onboarding`. `done`: go to step 5. Still `ready_to_sign`: "It doesn't show as signed
yet. Did the page say you're in?" Help from there; a fresh link from `get_signing_link` if it expired.

## Step 5: finish

- "You're in. A copy of your signed agreement is in your email."
- Payouts: say the line from `get_onboarding`'s `message` after "Tell them:", word for word. With `mercury_invite`
  `sent` it is: "You should see an email in your inbox right now to add your bank details for payouts. It comes from
  our parent company, 100 Partners LLC, through Mercury, our bank. Fill out the Mercury recipient form and you'll
  be added as a payout recipient." Add: "Not in your inbox? Check spam, or reply to Camila."
- Then go to step 6.

## Step 6: access to customers' tools

Customers will give them access to their tools and keys through Call a Human, never by email or chat. Say that in
one line, then call `get_access_setup` and walk through what's in `missing`, one at a time, checking with
`get_access_setup` again after each:

1. **Their address:** "Your Call a Human address is {address}. Customers invite you at {address with +customer}
   for their tools; it forwards to your inbox while you work with them. It only receives: never send from it."
   `inbox_confirmed` false: "Cloudflare just sent you an email to confirm your inbox. Click the link in it, then say
   done." No address yet: "It's being set up; it shows up here in a few minutes."
2. **GitHub (optional, for developers):** "Customers invite you to GitHub by username. Use a GitHub account whose
   email is your Call a Human address (set it private on GitHub). What's the username?" Save it with
   `update_my_profile` (`github_username`). Skip if they don't use GitHub.

Don't block on a step they can't do right now: say what's left and that `/call-a-human-expert:start access` picks
it up later. When `missing` is empty: "You're all set up." Add how the work happens (TG 2026-12-19): "Each customer
you work with gets a folder in HQ, under companies/call-a-human/projects/. To work on their tasks, open Claude in that
folder and type /call-a-human-expert:start task: it opens the task's own folder, and everything for it stays there."
Then follow `call-a-human-expert:take-calls` with the
Skill tool. If you cannot, tell them to type `/call-a-human-expert:start`.

The full guide: `/call-a-human-expert:start access`.

## Rules

- Never ask for bank account or routing numbers, tax IDs or the tax form's contents in chat. Those go only on the
  secure pages.
- Customers, never clients.
- Never invent pay, hours or terms. Use the tool's words.
- Questions you can't answer: camila@callahuman.co.

## Plugin updates

When `get_account` has `plugin_update`, follow its `message`: once per conversation, after doing what they asked, one line, "Your Call a Human plugin has an update. Want me to update it now?" On a yes, run its `command` in the shell, then say "Done. Open a new Claude window to use it." Never mention it twice.
