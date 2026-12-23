# Validation

On 23 December 2026 the site-specific 1.0.2 engine was deployed to eight hosts: three PVE, one PBS, three TrueNAS SCALE 25.10.6 and one Synology DS218play. Native engine checksums matched; TrueNAS logs confirmed 1.0.2 on all three systems.

Observed across development iterations: Bash/Python installation and update, previous-version retention, invalid syntax rejection, missing source preservation, local execution without container or repository mount, wrong server/export rejection, DSM remount and repeated five-minute cycles on PBS and TrueNAS White. PVE production hook remained unchanged.

Not every test was repeated on every host or version. DSM scheduled execution, OS upgrade persistence, real repository outage and blocked hard-NFS I/O remain unverified. The public source requires explicit server/export settings and has not been independently regression-tested. No GHCR image has been verified.
