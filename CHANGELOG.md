# Changelog

## 1.0.2

- Validate NFS identity using /proc/self/mountinfo, including Docker mounts and automounts.
- Support native Linux, TrueNAS containers and DSM without findmnt.
- Validate Bash and Python syntax, preserve previous versions and atomically replace individual destination files.
- Public source requires explicit server and export configuration instead of site-specific defaults.
