# KubeAid SBX kit

A Docker Sandboxes mixin for using KubeAid CLI with an agent such as Claude.
It installs KubeAid CLI v0.32.0 from a pinned GitHub release, verifies the
archive checksum, and provides task-specific operator instructions.

This example is also maintained separately at
[MAVRICK-1/kubeaid-sbx](https://github.com/MAVRICK-1/kubeaid-sbx).

## Run locally

Install [Docker Sandboxes](https://docs.docker.com/ai/sandboxes/) and set up
Claude authentication using the sandbox's supported authentication flow.
Then run from this directory:

```sh
sbx create --name kubeaid-claude claude --kit .
sbx run --name kubeaid-claude
```

`sbx create` without a workspace uses the sandbox's own filesystem. To work
with a specific repository, pass its path explicitly, preferably read-only
until write access is needed. Check `sbx create --help` for workspace options.
The kit itself does not create or change a Kubernetes cluster. Building this
v3 source kit requires a working OCI-capable Docker Buildx builder; offline
kit validation does not build v3 source kits.

## Access and boundaries

The kit permits access to public GitHub endpoints; it does not grant cloud,
Git, Kubernetes or registry access. A real bootstrap needs a working Docker
daemon, a config repository, its own credentials, and provider-specific
network access. Kubernetes access needs a specific kubeconfig and RBAC
permissions. Add only the endpoints and credentials needed for an approved
target; never put credentials in this public repository.

The CLI can authenticate to Git with an SSH agent using
`git.useSSHAgent: true`. Forwarding an agent does not expose the private key,
but code with socket access can request signatures. Use a dedicated,
least-privilege key and verify the actual sandbox forwarding configuration.
The operator's Git key and Argo CD's deploy key have different roles.

Agent instructions are guidance, not enforcement. Use sandbox network and
filesystem policy, scoped credentials, and target-side RBAC as the actual
security boundaries. Always review changes and explicitly approve mutating
operations.

## Update the CLI

Compare the asset hashes against the official
[release checksums](https://github.com/Obmondo/kubeaid-cli/releases), then
update the version and architecture hashes in `spec.dockerfile` and the
`provides` version in `spec.yaml` together.
The checksum pins the download; it does not itself verify a release signature.

## Project links

- [KubeAid CLI](https://github.com/Obmondo/kubeaid-cli)
- [KubeAid](https://github.com/Obmondo/KubeAid)
- [Docker Sandboxes kits](https://docs.docker.com/ai/sandboxes/customize/kits/)
