---
tags:
  - linux
  - "#virtual-machine"
  - "#hypervisor"
aliases:
  - 04-03-2026
link: "[[KVM-flow]]"
---
## **What is KVM ?**

- KVM stands for **Kernel-based Virtual Machine**. It's a Linux kernel feature that turns Linux into a hypervisor ( a system that can run virtual machine).
- Help VM execute instructions **directly on the CPY** ( near-native speed).

## **Compare KVM vs Virtual Box and VMware**

![[Pasted image 20260304131806.png]]

## **The main components**
### libvirt
- management layer (service + API) to create/start/stop VMs, define networks/bridges, storage pools.
- **virt-manager**: giao diện GUI dùng libvirt.

## **Networking in KVM**

- KVM ifseft doesn't " give Internet ". Internet depends on how the VM NIC (Network Interface Card) is connected: **NAT, bridge, or macvtap.**
	- **NAT ( virbr0 ) :** VM gets Private IP. 
	 ![[Pasted image 20260304131630.png]]
	
	- **Bridge ( br0 ) :** VM appears like a real machine on LAN. Works best on **Ethernet.**
		- In KVM, when I use bridge will create two MAC -> error
		- In VMWare or Virtual Box, also create MAC but It hide on from the router
     ![[Pasted image 20260304132901.png]]
	
	- **Macvtap (direct attacment ) :** often the best compromise on **Wifi** to let VM on the LAN, but host <-> guest may be limited.                         
	 ![[Pasted image 20260304133000.png]]

