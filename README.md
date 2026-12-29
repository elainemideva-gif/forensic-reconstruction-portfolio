# Forensic Reconstruction & DFIR Portfolio

Welcome to my Digital Forensics and Incident Response (DFIR) repository. This portfolio demonstrates reproducible incident investigations, network traffic analysis, log correlation, and automated artifact extraction using Linux command-line tools.

## Core Competencies

* Attack Timeline Reconstruction: Mapping multi-stage intrusions to the MITRE ATT&CK framework.
* Network Forensics: Packet inspection, C2 beacon detection, and payload extraction using Wireshark and TShark.
* Host & Log Analysis: Investigating Linux system logs (/var/log/auth.log, syslog, web access logs) and Windows Event telemetry.
* Investigative Scripting: Automating log parsing and Indicator of Compromise (IoC) extraction with Bash and standard Linux utilities (grep, awk, sed, sort).

## Featured Case Studies

* [Case 01: Linux SSH Brute-Force & Persistence Investigation](./case-01-linux-intrusioninvestigation-report.md) -*In progress*
* [Case 02: Network Traffic & C2 Beacon Analysis](./case-02-network-forensicsinvestigation-report.md) -*In progress*

## Forensic Tools & Scripts

* [extract_iocs.sh](./scripts/extracts_iocs.sh) - Bash utility for extracting public IPs, URLs, and SHA-256 hashes from raw log files.
