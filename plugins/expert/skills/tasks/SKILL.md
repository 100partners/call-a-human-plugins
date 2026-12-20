---
name: tasks
description: For Call a Human experts. Work a customer's task from its HQ folder - see your tasks, start one, ask the customer a question, post progress, fix or remove a comment, and deliver the finished work (note and files) so it goes to Review. Use when the person asks about their tasks, says start, deliver, hand in, send for review, "I'm done", or asks the customer something about a task.
user-invocable: false
allowed-tools: mcp__plugin_call-a-human-expert_call-a-human-expert__list_my_tasks mcp__plugin_call-a-human-expert_call-a-human-expert__get_task mcp__plugin_call-a-human-expert_call-a-human-expert__move_task mcp__plugin_call-a-human-expert_call-a-human-expert__comment_on_task mcp__plugin_call-a-human-expert_call-a-human-expert__edit_task_comment mcp__plugin_call-a-human-expert_call-a-human-expert__delete_task_comment mcp__plugin_call-a-human-expert_call-a-human-expert__deliver_task mcp__plugin_call-a-human-expert_call-a-human-expert__request_access Read Bash(curl -fsS -F files=@*)
---

# Call a Human: work a task

Every task has a short **ref** (six characters, on the dashboard). Its working folder in HQ is
`companies/call-a-human/projects/<customer>/tasks/<date>-<title>-<ref>/` (`projects/trials/<customer>/...` before the
customer pays), with `TASK.md` (the brief, due date, comments) at its top. Do the work in that folder.

## 1. Find the task

- In a task folder (or below one): read `TASK.md`; its `task_id` is the task.
- They named a ref or a title: use it (tools take the id or the ref).
- Otherwise call `list_my_tasks`, show them grouped by stage (customer, title, ref, due), and ask which.

Then call `get_task` for the latest stage, comments and `moves` (what you may do now). Read new comments before working:
the customer may have answered or changed something.

Check `access` too: the tools the task needs. `requested` means the customer has a secure page to add it and hasn't
yet; say so, and work on what you can meanwhile. `missing` means nobody asked: ask with `request_access` (after the
expert's yes to the why). Never ask for a value in a comment or in chat.

## 2. Start, ask, comment

- **Start**: if it's Pending and you're beginning work, offer to start it; on their yes, `move_task` with `to`
  `in_progress`. Not needed just to deliver: `deliver_task` starts it.
- **Ask the customer**: not enough to go on? Draft the question, show it, and on their yes `move_task` with `to` `ask`
  and the question as `note`. The task waits on the customer, who is emailed; their answer puts it back in progress.
- **Progress or a draft**: `comment_on_task`, after their yes to the exact text. The customer is emailed it.
- **Fix or remove a comment** you posted (a typo, a duplicate, too many updates): find its `comment_id` in `get_task`.
  `edit_task_comment` replaces the text (shown as edited, no new email); `delete_task_comment` removes it and the
  files posted on it. Only plain comments: moves like started or sent for review stay. Emails already sent can't be
  recalled, so say that. Show the new text, or which comment and files go, and call after their yes.

## 3. Deliver

Rules (TG 2026-12-19):
- **Nothing goes live before the customer approves.** Deliver the files themselves (the HTML, the CSV, the doc), never a
  published page, a deploy or a change to the customer's live site or accounts. Going live is a step after approval.
- **One delivery is one `deliver_task` call.** Don't comment first, don't start or move the task yourself: it posts
  one comment (the note, with the files on it), moves the task to Review (starting it on the way if it's Pending),
  and the customer gets one short "ready for your review" email. The note and files are on the task.
- Ask for access separately, before you need it, not as part of the delivery: each request is its own email.

When the work is done:

1. Check it against the task's **Dream outcome** (and Description) in `TASK.md` or `get_task`'s `done_when`. Say plainly
   what is met and anything that isn't. Don't deliver half-done work as done.
2. Pick the files: the ones in the task folder's `deliver/` folder if there is one, else ask which. Working files stay out.
3. Draft the **note** the customer reads: what was done, where it is (file names, links), and anything they should check
   or decide. Short, plain, in the customer's terms. No keys or passwords, ever.
4. Show the note exactly as it will be sent and the file list, and ask (`AskUserQuestion`, header `Deliver`):
   `Deliver` · `Edit the note` · `Not yet`.
5. On `Deliver`, call `deliver_task`:
   - Text files (.csv, .md, .txt, .json, .html, .tsv, .xml, .yaml): read each whole with Read and pass it in `files`
     as `{name, text}`, the text exactly as on disk.
   - Any other file (PDF, image, .xlsx, .docx, video): pass their absolute paths in `upload_files` (all files then go
     that way), and run the `upload.command` it returns once with Bash, right away. The link works once, for 15 minutes.
     Nothing is delivered until it runs; its answer says when the task went to Review.
6. Say it's in Review and the customer was emailed. They approve it (you're emailed it was approved) or send it back
   with what to change (you're emailed; it's back In progress: read their comment with `get_task`, fix it, and
   deliver again). That loop runs until they approve.

If a tool says a move isn't open (for example it's still Pending, or waiting on the customer), say why and offer the
move that is.

## If the connection is not signed in

Say: "The call-a-human-expert connection is not signed in. Type `/mcp`, pick `call-a-human-expert`, and sign in." Then stop.
