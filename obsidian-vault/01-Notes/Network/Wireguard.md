---
tags:
  - network
  - layer3
  - protocol
---
## **What is WireGuard ?**
- WireGuard is a VPN protocol modern, used to create  ==encrypted tunnel== between devices over the internet. Its commonly used for:
	- ==Client-to-Site VPN==: laptop connect to compay or VPS
	- ==Site-to-Site VPN==: Connect between two LANs over the Internet
	- ==Mesh VPN==: mutilple nodes connected to each other( Tailsacle/NetBird 

## **How does WireGuard operate ?**
- It's oprate in ==Layer 3==. It transport IP packets through a virtual tunnel.
- when we install WireGuard, the system will create a virtual interface: ==wg0==.
- WireGuard used to ==UDP==.
- WireGuard uses the model: ==Publiec key/ Private Key==.
