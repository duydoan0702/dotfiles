---
tags:
  - network
  - server
---
## **What is OpenNMS?**
- OpenNMS is an **open-source network and service monitoring platform.**
- It is used to monitor: network device, server, service, operational status, performance, faults and alerts.
## **How is OpenNMS works?**
![[Pasted image 20260317162015.png]]

### Poller
| Aspect                      | Explanation                                                                                                                         |
| --------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| Component Name              | **Poller**                                                                                                                          |
| Main Role                   | Poller is the OpenNMS component responsible for **periodically checking whether services on monitored nodes are still available**.  |
| Main Purpose                | It helps OpenNMS determine whether a node or service is **up, down, reachable, or unavailable**.                                    |
| How It Works                | Poller sends a service-specific check to a target node, waits for a response, and records the result.                               |
| What It Checks              | It can check services such as **ICMP, HTTP, HTTPS, [[SNMP ( Simple Netowrk Management Protocol )]], SSH, FTP, NTP**, and others.                                           |
| Input                       | Poller works on nodes and services that OpenNMS has already discovered or identified.                                               |
| Output                      | It produces service status results that can later generate **events, alarms, and service availability updates**.                    |
| Related Question It Answers | “Is this node or service still working right now?”                                                                                  |
| Difference from Discovery   | **Discovery** finds devices in the network, while **Poller** repeatedly checks whether their services are still operational.        |
| Difference from ICMPD       | **ICMPD** focuses on ping-based reachability, while **Poller** can check many different service types beyond ICMP.                  |
| Importance in OpenNMS       | Poller is essential because it provides the continuous status-checking mechanism needed for fault detection and service monitoring. |
| Example in This Project     | Poller can check whether the **VyOS router responds to ICMP/SNMP** and whether the **Web Server responds to HTTP/HTTPS**.           |
| Practical Value             | It helps detect failures such as a web server going down, a service stopping, or a monitored node becoming unreachable.             |
| Simple Definition           | **Poller = periodic service checking in OpenNMS**.                                                                                  |