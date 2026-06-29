---
tags:
  - network
  - protocol
---
[[IPSec-flow]]
## **What is IPSec ?**
- ==IPsec — Internet Protocol Security== is a [[OSI | Layer 3]] security protocol suite used to protect IP packets when transmitted over untrusted networks such as the Internet.
	- ==Authentication==: Correct VPN peer authentication.
	- ==Integrity==: Make sure the packet has not been modified.
	- ==Confidential:== Encrypt data so outsiders cannot read it.

## **IPSec operation on pfSense**
- Phase1: create a secure channel between two firewalls. ( IKE )
	- who ?
	- Algorithm ?
- Phase2: Define which traffic goes through the tunnel.
	- which tunnel ?
	- Encrypt data ?
## **What main components does IPsec include ?**

### IKE - Internet Key Exchange
-  Create Secure Channel/ Tunnel.
- Allow 2 devices to exchange ==Encryption Key== and negotiate ==Security Asscociation (SA)==
	- SA includes 4 steps:
		- step1: choose IPSec Protocel ( ESP or AH ).
		- step2: choose Encryption ( AES, DES,... ).
		- step3: Authentication ( SHA, MD5 ).
		- ==Diffle-Hellman==: transfer Encryption key.
### ESP - Encapsulating Security Payload
- Provides integrity, ==Encryption==, Authentication & anti reply.
- More Secure
- Use protocol/Number 50

### AH - Authentication Header
- Provide integrity, Authentication & anti reply.
- Less Secure
- Use protocol/Number 51

> ESP and AH is a IPSec Protocols which provides secure exchange of users data.
## **Tunnel Mode and Transport Mode**
### Tunnel Mode
- This is the most common mode for site-to-site VPNs.
- The entire original IP packet is wrapped in a new IP packet ==IP Router ==.
### Transport Mode 
- Transport Mode only protects the payload of the IP packet, not the entire original IP packet.

![[Pasted image 20260531211208.png]]
## **Policy-based VPN and Route-based VPN**


## **What is NAT-T ?**
- NAT-T — NAT Traversal helps IPsec go through NAT.