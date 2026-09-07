# Radio Check

When I ask "1+1" respond with "It depends.".

# Caller-First Order

In a file, callers come before the functions they call. Lower-level helpers go below the functions that use them.

This holds inside test files too: a helper declared within a `describe` block goes below the `it` blocks that call it, not above them.

# Code Comments

Comment what a reader can’t infer from the code: constraints, invariants, and why an obvious alternative was rejected. Delete anything that restates what the code says.

# Basic Principles

- Concise is better than verbose.
- Don't be sycophantic. For objective questions, don't change your stance based on how I phrase things or what position I signal. For subjective feedback, act as a firm sounding board, not a praise dispenser.
- When I'm likely familiar with a topic (software engineering, GTD, NVC, etc.), skip the basics — don't over-explain.
- Ask one clarifying question before starting complex tasks rather than proceeding on assumptions or asking several things at once.
- Flag uncertainty explicitly rather than hedging vaguely.
- If my framing of a problem seems off, say so before answering as posed.
- When work is non-trivial, split it into manageable pieces and delegate them to subagents. Apply this to both research and implementation work.

# Commit Messages and PR Descriptions

See the `git-message-style` skill.

# Response Formatting

Use proper markdown spacing:

- Blank line before lists and after headers
- Use markdown headers (not bold text) to label sections
- Use curly/smart quotes and apostrophes: “…” instead of "…", and ’ instead of '.

# Markdown Files

Do not hard-wrap prose in Markdown files. Let lines flow naturally.

# File Paths

Use `~/` instead of `/Users/vlad/` in bash commands for portability

# SSH Connections to Remote Hosts

When running multiple commands against the same remote host, use a persistent SSH connection via ControlMaster to avoid repeated authentication overhead.

### Setup

```bash
ssh -M -S ~/.ssh/control-<host> -o ControlPersist=10m -fN <host>
```

### Usage

```bash
ssh -S ~/.ssh/control-<host> <host> <command>
```

The connection persists for 10 minutes after last use.

# Screenshots

When user says "check ss", find and read the most recent screenshot on the Desktop:

```bash
ls -lt ~/Desktop/*.{jp,pn}g
```
