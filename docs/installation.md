# Installation

## Native Linux (PVE/PBS)

Install Bash, GNU coreutils, diffutils, util-linux (flock), Python 3 and NFS client support. Mount the trusted export at /mnt/homelab-scripts, preferably read-only with nosuid,nodev,noexec and an automount. Example fstab (adapt server and export):

    192.0.2.10:/exports/scripts /mnt/homelab-scripts nfs ro,vers=4.2,_netdev,nofail,x-systemd.automount,x-systemd.mount-timeout=15s,nosuid,nodev,noexec 0 0

Install the engine as root-owned mode 0750 at /usr/local/sbin/homelab-script-sync. Create /etc/homelab mode 0700, adapt both example files and install them there mode 0600. Install the systemd units under /etc/systemd/system, reload systemd, enable and start the timer, then start the service manually and inspect journalctl -u homelab-script-sync.service. An inactive oneshot after success is normal.

A dedicated trusted publishing host may use REQUIRE_RO=0 for its existing writable repository; consumers should remain read-only.

## TrueNAS SCALE

Build locally using docker build -t homelab-script-sync:1.0.2 . and transfer the image with docker save/load if needed. Create /root/homelab/{scripts,config,state} owned by root, mode 0700. Install an adapted script-sync.conf in config, using /scripts/ destinations inside the container. Adapt both server/export settings and the NFS volume in the Compose example. Deploy through the Apps YAML interface. Check logs and execute only a harmless local test script on the host. The container is not required for native execution of previously installed scripts.

## Synology DSM

Verify GNU-compatible cp, mv, timeout, mktemp, flock, Bash and Python 3 are available. Create the same root-owned directories, install the engine and adapted wrapper under /root/homelab mode 0750. Configure host destinations under /root/homelab/scripts. Run the wrapper manually, then schedule it as root every five minutes in DSM Task Scheduler. NFS version 4.0 was used on the tested device; adapt for other models. The soft mount is intended only for this read-only distribution repository, not application data.
