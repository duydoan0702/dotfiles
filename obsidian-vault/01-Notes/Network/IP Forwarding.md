---
tags:
  - network
  - "#layer3"
---
## **What is IP Forwarding?**
- IP forwarding is the mechanism that allows a computer or network device to forward IP packets from one [[Network Interface]] to another.
- if it receives packets and then **passes them onward**, it behaves like a **router**.

> [!NOTE]
> IP forwarding is the ability that lets a Linux machine act like a packet-forwarding device between networks.

## **How to enable IP forwarding**
### Termporary
```
sudo sysctl -w net.ipv4.ip_forward=1
```
### Persistently

```
echo 'net.ipv4.ip_forward=1' | sudo tee /etc/sysctl.d/99-ipforward.conf  
sudo sysctl --system
```

## **How to check IP forwarding**
```
cat /proc/sys/net/ipv4/ip_forward
```