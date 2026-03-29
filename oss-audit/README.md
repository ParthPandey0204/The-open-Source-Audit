# OSS Audit: VLC Media Player

This repository contains a shell-script based audit project focused on VLC Media Player for an Open Source Software capstone submission. The work is organised around the five required scripting tasks from the problem statement and is written for a Linux environment.

## Project Overview

The selected software is `VLC Media Player`, a widely used open-source multimedia player maintained by the VideoLAN community. The scripts in this repository examine the Linux environment around VLC, inspect installation details, analyse logs, and generate a short open-source manifesto.

## Repository Contents

```text
oss-audit/
|-- system_identity.sh
|-- foss_inspector.sh
|-- disk_auditor.sh
|-- log_analyser.sh
|-- manifesto_generator.sh
|-- LICENSE
`-- README.md
```

## Script Mapping

1. `system_identity.sh`
   Produces a system identity report with Linux distribution, kernel, shell, uptime, and host details.
2. `foss_inspector.sh [package]`
   Checks whether a package is installed and prints its detected version along with a short FOSS philosophy statement.
3. `disk_auditor.sh`
   Audits key Linux directories and inspects the VLC configuration directory in the current user profile.
4. `log_analyser.sh <logfile> [keyword]`
   Counts keyword matches in a log file and shows the last five matching lines with line numbers.
5. `manifesto_generator.sh`
   Interactively creates a timestamped personal open-source manifesto as a text file.

## Requirements

- Linux environment with Bash available
- Standard Unix utilities such as `awk`, `grep`, `stat`, `du`, `tail`, and `wc`
- Optional package managers supported by the inspector: `dpkg-query`, `rpm`, or `pacman`

## Usage

Make the scripts executable:

```bash
chmod +x *.sh
```

Run the scripts:

```bash
./system_identity.sh
./foss_inspector.sh vlc
./disk_auditor.sh
./log_analyser.sh /var/log/syslog error
./manifesto_generator.sh
```

## Why VLC

VLC Media Player is a strong example for an OSS audit because it is widely adopted, cross-platform, distributed under the GPL, and sustained by a recognisable open-source community. It also leaves a visible footprint on Linux systems through package metadata, configuration files, and runtime logs, which makes it suitable for shell-based inspection tasks.

## Notes

- The repository has been cleaned up from the starter-template state and now uses accurate script descriptions, safer shell patterns, and clearer output formatting.
- `manifesto_generator.sh` creates timestamped `manifesto_*.txt` files in the working directory when run.
- If you want to include your institutional registration number in the submission, add it to this README or script headers before submitting.
