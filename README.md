# HomeLab Script Sync

Centralized distribution of Bash and Python scripts over NFS, with independent local execution. Designed for Proxmox VE, Proxmox Backup Server, TrueNAS SCALE and Synology DSM.

## Design

A trusted administrator publishes scripts to an NFS repository. Each host maintains a local mapping of source, destination and permissions. Every five minutes the engine checks the mounted export and server address, validates script syntax, compares contents, preserves the previous version and replaces changed files by rename. It does not execute distributed scripts. Existing local scripts remain available independently of the repository.

## Quick start

See [installation](docs/installation.md), [security](docs/security.md), [rollback](docs/rollback.md) and [validation](docs/validation.md). Configure EXPECTED_SERVER and EXPECTED_EXPORT explicitly. Examples use documentation-only addresses and must be adapted.

The public 1.0.2 source is derived from the eight-host deployment; private default server/export values were replaced by mandatory environment settings. The public variant was built and smoke-tested successfully on TrueNAS White on 23 December 2026 with explicit NFS identity settings and an empty mapping. The source diff confirmed only the two default settings changed.

## License

MIT — Cristiano Vitali.
