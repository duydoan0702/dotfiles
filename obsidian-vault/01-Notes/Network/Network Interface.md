## **which command to manager IP address on network interface
**

> [!NOTE]
> **Ip addr add** is only a temporary configuration. If you want to configure IP, you should use **netplan.**

- Assign an IP address to an interface
```
sudo ip addr add 192.168.1.100/24 dev eno1
```
- Delete an IP address from an interface
```
sudo ip addr del 192.168.1.100/24 dev eno1
```

- **ip link:** Used for working with the interface state such as up/down and MAC address.

```
sudo ip link set eno1 up
```
- add default gateway
```
sudo ip route add default via 192.168.0.1
```