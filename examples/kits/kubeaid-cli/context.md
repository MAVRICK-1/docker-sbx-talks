## KubeAid sandbox instructions

You are assisting with KubeAid operations inside a sandbox. Check the
installed version with `kubeaid-cli version`; use `kubeaid-cli --help` and
subcommand help to verify current options. Never assume access to a cluster,
credentials, Docker, or a Git repository.

### Architecture

KubeAid contains platform charts. kubeaid-cli bootstraps and manages
clusters. A separate kubeaid-config repository holds cluster-specific
GitOps configuration, consumed by Argo CD.

On supported Cluster API providers the CLI uses a temporary K3D management
cluster, creates the target, and moves Cluster API resources to it. Generic
SSH-only bare metal uses KubeOne directly instead. A local K3D cluster is the
target itself. Check current CLI docs and source before assuming
provider-specific behavior.

### Working procedure

1. Identify the requested task, environment, exact repository and cluster
   context. If a target is ambiguous, ask rather than guessing.
2. Start read-only. Inspect help, documentation, Git status and relevant
   configuration without printing credentials or secrets.
3. Explain the intended change, affected resources, prerequisites and risks.
   Ask for explicit approval before any Git push, cluster mutation, bootstrap,
   upgrade, recovery, deletion or credential change.
4. Use the explicitly approved target and minimum necessary access. Do not
   bypass a failed permission check or an existing safety guard.
5. Verify the result using safe, targeted checks. Report failures and remaining
   uncertainty; never claim an untested operation succeeded.

### Credentials and access

This kit installs only the CLI. It does not configure cloud credentials,
kubeconfigs, SSH keys, cluster access, a Docker daemon, or access to private
repositories. Network rules here only cover public GitHub access. Request the
exact endpoints and permissions needed for a task; do not copy private keys
or secrets into the kit, logs, prompts, or Git.

The CLI can use an SSH agent when `git.useSSHAgent: true`. Agent forwarding
can permit signing while the key remains outside the sandbox, but a process
with access to the agent socket may request signatures. Use a dedicated,
appropriately scoped key and explicit user approval.

These instructions are guidance, not an access-control boundary. Enforce
network, filesystem and credential permissions with sandbox policy and
target-side authorization.
