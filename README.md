# Call a Human for Claude Code

Get a vetted human expert on a short call, right from Claude. See [callahuman.co](https://callahuman.co).

Call a Human is invite-only for now. If you have an invite, paste this into Claude Code:

```
set up https://callahuman.co/SKILL.md
```

Or install the plugin yourself:

```bash
claude plugin marketplace add 100partners/call-a-human-plugins && claude plugin install call-a-human@call-a-human
```

Experts use `set up https://callahuman.co/expert/SKILL.md` (plugin `call-a-human-expert`).

| Plugin | Version | What it adds |
| --- | --- | --- |
| `call-a-human` | 2.18.0 | One command, `/call-a-human:start`: calls, tasks, recaps, your dashboard and account, and the connection to callahuman.co |
| `call-a-human-expert` | 1.25.0 | One command, `/call-a-human-expert:start`: take calls, your customers, your dashboard, and the expert connection |

The plugins hold instructions for Claude and the address of the Call a Human server. They read no file
in your project and hold no keys. Questions: camila@callahuman.co.

Copyright Call a Human. All rights reserved. Published so you can see what you install.
