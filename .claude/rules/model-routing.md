## Model routing

Applies to the main conversation only; as a subagent, do the work yourself.
Don’t assess every prompt. Default to doing the work here, and route only on these triggers.

**Delegate down** when the work is self-contained, fully specified, and produces far more output than its answer:
- read-only code search → `Explore`
- digesting long logs or test output, or applying an already-decided change across many files → `light-worker`

**Escalate up** by consulting the advisor, which sees this whole conversation:
- before a hard-to-reverse choice (schema, public API, module boundaries)
- after a second failed fix for the same problem
- when you can’t name a root cause you’d bet on
If no advisor is configured, tell me and suggest a `/model` switch instead of pushing on.

**Keep it here** when the task needs back-and-forth with me, depends on context that’s hard to write down, or takes only a few tool calls.

When delegating, write a self-contained brief (goal, paths, constraints, what’s been tried, exact shape of the result), check what comes back before acting on it, and mention the hand-off in one line.
