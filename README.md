# HomeLab Script Sync

Centralized distribution of Bash and Python scripts over NFS, with independent local execution. Designed for Proxmox VE, Proxmox Backup Server, TrueNAS SCALE and Synology DSM.

## Design

A trusted administrator publishes scripts to an NFS repository. Each host maintains a local mapping of source, destination and permissions. Every five minutes the engine checks the mounted export and server address, validates script syntax, compares contents, preserves the previous version and replaces changed files by rename. It does not execute distributed scripts. Existing local scripts remain available independently of the repository.

## Quick start

See [installation](docs/installation.md), [security](docs/security.md), [rollback](docs/rollback.md) and [validation](docs/validation.md). Configure EXPECTED_SERVER and EXPECTED_EXPORT explicitly. Examples use documentation-only addresses and must be adapted.

The public 1.0.2 source is derived from the eight-host deployment; private default server/export values were replaced by mandatory environment settings. The public variant was built and smoke-tested successfully on TrueNAS White on 23 December 2026 with explicit NFS identity settings and an empty mapping. The source diff confirmed only the two default settings changed.

## Operational validation — 24 December 2026

A real script update was distributed automatically by the existing timers to four Proxmox VE/PBS consumers in 64–264 seconds. All four resulting checksums matched; no update errors were observed. This validates unattended distribution in the deployed private variant, not a new public release.

## License

MIT — Cristiano Vitali.

## Published container

`docker pull ghcr.io/cristianovitali/homelab-script-sync:v1.0.2`

GitHub Actions completed successfully and the image was pulled successfully on 23 December 2026. Registry digest: `sha256:a64734b4230ffa5ba0aba612e5cca97ec8a4dd5413fd35dadfc0e56237812ca3`. Anonymous access was not independently isolated from any existing Docker credentials.
