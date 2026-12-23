# Architecture

One NFS publishing repository, one common engine and per-host mapping files. Native systemd scheduling on PVE/PBS, a restricted container on TrueNAS and DSM Task Scheduler on Synology. Distribution is independent of script execution and must not be a prerequisite for storage recovery or service startup. The engine is deployed separately from the scripts it distributes. Repository loss must not require removal of local copies. No extra broker or hardware is required.
