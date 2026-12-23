# Rollback

Stop scheduling before rollback. Correct the master or remove the mapping to prevent reinstalling the unwanted version. Inspect destination.previous, copy it to a temporary file in the destination directory preserving ownership and permissions, then rename it over the destination. Validate and test before execution. Resume scheduling after correcting the master. Restore a separately retained engine or previous container image for engine rollback. Keep independent backups; only one previous script version is retained.
