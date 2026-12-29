# Incident Investigation Report: Network 

## 1. Executive Summary
- **Incident Type:** Phishing Payload Delivery followed by Periodic HTTPS Command-and-Control (C2) Beaconing
- **Target Host:** Internal Workstation ('DESKTOP-FINO4', IP:'10.0.2.15')
- **Data Sources Analyzed:** Full Packet Capture ('capture.pcap'), Zeek HTTP/DNS/SSL Logs
- **Tools used:** Wireshark, Tshark, CyberChef,'extract_iocs.sh'

## 2.Attack Timeline Reconstruction
- **14:02:11 UTC- Initial Access (T1566):** Workstation '10.0.2.15' resolved malicious domain 'cdn-update-service.example' and download 'invoice_doc.zip' over HTTPfrom '198.51.100.42'.
- **14:03:05 UTC- Payload Staging (T1105):** Second-stage binary ('stage2.dll') retrieved via HTTP GET '/assets/update.bin' from '198.51.100.42'.
- **14:04:18 UTC- Command & Control (T1071.001):** Infected host initiated automated HTTPS POST callbacks to '203.0.113.77' every 60 seconds with consistent payload sizes (248 bytes).

## 3.Technical Analysis & Tshark Commands
- **Isolating HTTP Downloads & C2 Beacons:**
'tshark -r capture.pcap -Y "http.request or tls.handshake.type == 1" -T fields -e  frame.time -e ip.src -e ip.dst -e http.host -e tls.handshake.extensions_server_name'
- **Key Findings:** Filtering packet intervals revealed an exact 60-second heartbeat ('delta_time' ~60.0s) from '10.0.2.15' to '203.0.113.77', confirming automated C2 beaconing rather than human browsing.

## 4.Indicators of Compromise (IoCs)
- **Payload Staging IP:** '198.51.100.42'
- **C2 Server IP:** '203.0.113.77'
- **Malicious Domain:** 'cdn-update-service.example'
- **Malicious URL:** http://198.51.100.42/assets/update.bin

## 5.Containment & Remediation
1. Blocked '198.51.100.42', '203.0.113.77', and 'cdn-update-service.example' at the perimeter firewall and DNS sinkhole.
2. Isolated workstation '10.0.2.15' from the corporate VLAN for full memory capture and reimaging.
3. Audited proxy and DNS logs across all endpoints to verify no other hosts communicated with the C2 infrastructure.
