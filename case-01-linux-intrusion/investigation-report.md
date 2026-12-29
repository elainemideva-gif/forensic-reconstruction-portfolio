# Incident Investigation Report: Linux SSH Brute-Force & Persistence


## 1. Executive Summary

- **Incident Type:** Automated SSH Credential Brute-Force followed by Privilege Escalation and Cron Persistence
- **Target System:** Ubuntu 22.04 LTS Server ('web-prod-01', Internal IP: '10.0.1.14')
- **Data Sources Analyzed:** '/var/log/auth.log', '/var/log/syslog', '/etc/crontab', '/home/deploy/.ssh/authorized_keys'
- **Tools Used:** Linux CLI Utilities ('grep', 'awk', 'sed', 'sort', 'uniq', 'stat'), 'extract_iocs.sh'

## 2. Attack Timeline Reconstruction

- **02:11:04 UTC- Brute Force (T1110.001)** 412 failed SSH login attempts targeting 'root' and 'deploy' from '198.51.100.88' in '/var/log/auth.log'.
- **02:18:49 UTC- Initial Access (T1078)** Successful SSH login for deploy from '198.51.100.88' (port 51422). 
- **02:19:33 UTC- Privilege Escalation (T1548.003)** User 'deploy' executed 'sudo su' to gain root shell. 
- **02:21:10 UTC- Account Manipulation (T1098.004)** Unathourized SSH public key added to '/home/deploy/.ssh/authorized_keys' (verified via 'stat' modified timestamp).
- **02:23:05 UTC- Persistence (T1053.003)** Malicious cron job added to '/etc/crontab' fetching http://203.0.113.45/upd.sh every 15 minutes.

## 3. Technical Analysis & Linux Commands Used

- **Isolating the Brute-Force IP:**

'grep "Failed password" /var/log/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr | head -n 5'

- **Key Findings:** IP '198.51.100.88' generated 412 failed logins in 7 minutes before compromising 'deploy', escalating to 'root', and installing cron persistence.  .

## 4. Indicators of Compromise (IoCs)

- **Attacker Source IP:** '198.51.100.88'
- **C2 / Payload Hosting IP:** '203.0.113.45'
- **Malicious URL:** 'http://203.0.113.45'
- **Compromised Account:** 'deploy'

## 5. Containment & Remediation Actions

1. Blocked '198.51.100.88' and '203.0.113.45' using  'ufw'.
2. Removed the malicious cron entry from '/etc/crontab' and unauthorized key from 'authorized_keys'.
3. Disabled SSH password authentication ('PasswordAuthentication no') and rotated credentials.
