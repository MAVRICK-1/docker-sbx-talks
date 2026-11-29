# Docker Sandbox Talks and Labs

Hands-on materials for learning how to run AI coding agents in Docker
Sandboxes, control their access, and package tools and instructions as
reusable kits.

These labs were originally prepared for **Let Your AI Agent Code, Not
Compromise**, a pre-DevFest Kolkata 2026 workshop by Rishi Mondal.

## What you'll learn

- Run an agent in a sandbox and understand what is isolated.
- Configure network access and credentials without putting secrets in a kit.
- Build and share v3 OCI kits that add tools and agent instructions.
- Explore local models, Docker Offload, and cloud sandboxes.

## Get started

Start with [setup](labs/00-setup.md), then follow the labs in order. You need
Docker, the `sbx` CLI, and credentials for the agent you choose. Some features
also require a Docker account or a paid cloud plan; see the individual labs.

| Lab | Topic |
|---|---|
| [00: Setup](labs/00-setup.md) | Check prerequisites |
| [01: Model Runner](labs/01-model-runner.md) | Run a local AI model |
| [02: Docker Offload](labs/02-docker-offload.md) | Run supported workloads remotely |
| [03: First sandbox](labs/03-first-sandbox.md) | Create a sandboxed agent |
| [04: Break it on purpose](labs/04-break-it-on-purpose.md) | Explore isolation boundaries |
| [05: Network and secrets](labs/05-network-policy-secrets.md) | Control access and credential handling |
| [06: Kits](labs/06-kits.md) | Build and share a sandbox kit |
| [07: Cloud sandboxes](labs/07-cloud-sandboxes.md) | Run an agent in Docker Cloud |

## Kit examples

The [examples directory](examples/kits/) contains small v3 mixins and a
practical [KubeAid CLI kit](examples/kits/kubeaid-cli/). The KubeAid kit
installs a checksum-pinned CLI and supplies operator guidance to an agent.
It does **not** create a cluster or provide cloud credentials, kubeconfig, or
access to private repositories.

From the KubeAid example directory, after installing and authenticating
Docker Sandboxes:

```sh
cd examples/kits/kubeaid-cli
sbx create --name kubeaid-claude claude --kit .
sbx run --name kubeaid-claude
```

Building a source kit requires a working OCI-capable Docker Buildx builder
and network access to its dependencies. See the [kit README](examples/kits/kubeaid-cli/README.md)
for prerequisites, access boundaries, and version updates. Cloud sandboxes
have separate credentials and network policies; local source kits may still
need a local build.

## Safety and reference

Agent instructions are guidance, not a security boundary. Restrict workspace,
network, and credential access to what a task needs, and review operations
before granting write access. Sandbox isolation reduces risk but does not
replace authorization or operational review.

- [SBX command cheatsheet](cheatsheets/sbx-commands.md)
- [Docker Offload cheatsheet](cheatsheets/docker-offload-commands.md)
- [Troubleshooting](troubleshooting.md)
- [Docker Sandboxes documentation](https://docs.docker.com/ai/sandboxes/)
- [Docker Sandbox Kit Specification](https://github.com/docker/sandbox-kit-spec)

Docker Sandboxes and the v3 kit format are evolving. If a command differs
from the lab, check `sbx COMMAND --help` and the current documentation.
