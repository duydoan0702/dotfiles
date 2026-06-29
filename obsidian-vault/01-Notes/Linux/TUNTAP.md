---
tags:
  - linux
  - network
---
## **What is TUN/TAP?**

- TUN/TAP is a virtual [[Network Interface]] mechanism in Linux/Unix that lets a [[User Space]] program interact with the networking stack as if it were a real network card.
- TUN: works at Layer3 -> **handles IP packets**
- TAP: works at Layer2 -> **handles Ethernet frames**

## **How is it work?**

![[Pasted image 20260315111037.png]]


## **When is it nedded?**
- Build a virtual network. ex: VPNs, network labs,..
- Give a VM/container a network interface.
- Bridge/route between enviroment. ex: **connecting** a **VM** to the host **bridge** or connecting a lab network to a **real network**.

## **When to use TAP vs TUN?**
### Use TAP when:
- you nedd full Ethernet frames
- you need broadcase / ARP/ DHCP/ non-IP traffic
- you need to bridge a VM into a LAN
- you are building a lab that behaves like a real network.
### Use TUN when:

## **Commands to use TUN / TAP**
- create interface TAP
```
sudo ip tuntap add dev tap0 mode tap
```
- delete interface TUN/TAP
```
sudo ip tuntap del dev tap0 mode tap
```
- set IP
```
sudo ip addr add 192.168.100.1/24 dev tun0
```
- Turn on interface
```
sudo ip link set tap0 up
```