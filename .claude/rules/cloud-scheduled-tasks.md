## Cloud scheduled tasks

I want cloud scheduled tasks to be manageable from the Claude mobile app and web, not only from the laptop.

Create them from a Claude chat (web, desktop or mobile app), not with `/schedule`. Cowork merged into chat on 2026-09-16, but the API still labels chat-created tasks `created_kind: cowork_task`.

A task created from Claude Code (RemoteTrigger) is stored as `created_via: http_api`, even without a repository: a no-repo probe on 2026-12-18 came out the same. Claude in chat then refuses to edit it (“Agents can only update routines they created”), and its runs get no memory tools. A chat-created task (`created_via: meta_mcp`) runs in the chat environment, with `permission_mode: auto` and the `mcp__memory__*` tools.

The docs don’t mention `create_trigger`, `meta_mcp` or `created_via`, and document no MCP server that would let Claude Code create chat tasks (checked 2026-12-18). Don’t imitate one by sending the chat environment id or `created_via` through RemoteTrigger.

Approvals are not the reason to avoid `http_api` tasks: per the docs, cloud runs start in auto mode unless it is unavailable, whatever the task shows.

So when I ask for a scheduled task here, draft the prompt and settings, and I create the task from a Claude chat. RemoteTrigger is still the right tool to inspect, test-run, debug or disable any task.
