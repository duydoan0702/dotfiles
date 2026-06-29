---
tags:
  - "#protocol"
  - network
---
## **What is SNMP?**
- It is a protocol used to ==monitor and manage== network devices such as routers, switches, servers, printers, firewalls, and wireless devices.

## **What is SNMP used for?**
- SNMP helps network administrators monitor device ==performance== and ==availability== , keeping the network healthy and efficient. It aslo ==supports bandwidth== optimization, ==interface/port management==, and ==faster troubleshooting==. Monitoring tools usually present this data in ==dashboards and graphs==.

## **How does SNMP work?**

![[Pasted image 20260326223958.png]]

## **The 5 mains compnents of SNMP**
### a, SNMP Manager
- The SNMP Manager, also called ==NMS (Network Management Station)==, is the central system that monitors the network. It ==send queris to agent, receives reponses, configures variables, and records events.==

### b, Managed Device
- A managed device is an SNMP-capable device monitored by the manager, such as a router, switch, printer, or wireless device.

### c, SNMP Agent
- An SNMP agent is software running on a device. It ==responds to SNMP requests== by ==providing status information and metrics==. The agent gathers, stores, and sends monitoring data to the manager.
### d, MIB ( Management Information Base )
- MIB is a structure that defines how information is exchanged in an SNMP system. It acts as a shared database between the agent and the manager, ==storing data and defining manageable objects==.

### OID ( Object Identifier )
- OID is the ==identifier== or ==“address” used to identify the object being monitored==. OIDs are organized ==hierarchically== within the MIB structure.

## **SNMP version**
### SNMPv1
- This is the first SNMP version. It uses **32-bit counters** and **clear-text community strings**, so it is less secure than newer versions.
### SNMPv2
- SNMPv2 replaces 32-bit counters with **64-bit counters**, but it still has security issues because it relies on community strings.
### SNMPv3
- SNMPv3 adds **authentication** and **encryption**, which helps prevent unauthorized access and makes it much more secure than v1 and v2.
## **SNMP Tools**
### snmpwalk
- snmpwalk is a command used to ==walk through an OID subtree== and retrieve ==multiple related objects== under that branch.
### snmpget
- snmpget is a command used to ==retrieve one specific SNMP value== form a device by querying an ==exact OID==.
