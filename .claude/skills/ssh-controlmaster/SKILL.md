---
name: ssh-controlmaster
description: Use a persistent SSH connection via ControlMaster when running multiple commands against the same remote host, to avoid repeated authentication overhead. Use when about to run several ssh commands in a row against one host.
---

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
