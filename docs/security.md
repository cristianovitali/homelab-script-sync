# Security and limitations

The repository and local mapping are trusted administrative inputs. A compromised publisher can distribute code that may later run as root. Restrict write access, protect local configuration and review every change. NFS address/export checks are not cryptographic authentication. Syntax checks do not prove safety or correctness.

The container has no network namespace connectivity, no Docker socket, no published ports, a read-only root filesystem and all capabilities dropped. Only designated script and state directories are writable. It runs as UID 0. This is not a security boundary against a malicious repository.

Atomic rename applies per destination, not to a multi-file release. The previous copy is not itself atomically updated. Unchanged files do not have permissions repaired. A busy lock exits successfully without syncing. Hard NFS I/O can outlast user-space timeouts. Mount parsing assumes simple unescaped paths and IPv4. No automatic engine self-update, signature verification or automatic script execution is implemented.
