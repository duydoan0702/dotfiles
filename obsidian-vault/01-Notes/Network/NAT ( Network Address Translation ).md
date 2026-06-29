---
tags:
  - network
  - layer3
---
## **What is NAT?**
- It is a technique used to **modify IP addresses inside packets** when the packets pass through an intermediate device, usually: router, firewall, host.

# 4. Step 2: add NAT and FORWARD rules

Chạy trên **host Arch Linux**:

sudo iptables -t nat -A POSTROUTING -s 192.168.1.0/24 -o wlan0 -j MASQUERADE  
sudo iptables -A FORWARD -i tap0 -o wlan0 -j ACCEPT  
sudo iptables -A FORWARD -i wlan0 -o tap0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

## Giải thích từng dòng

## Explain each line

### Dòng 1

sudo iptables -t nat -A POSTROUTING -s 192.168.1.0/24 -o wlan0 -j MASQUERADE

**Tiếng Việt**  
Rule này nói rằng:

- mọi gói đi ra từ mạng `192.168.1.0/24`
    
- khi thoát qua `wlan0`
    
- thì hãy **NAT/MASQUERADE**
    

Nghĩa là đổi source IP của OpenNMS thành IP của host trên `wlan0`.

**English**  
This rule says:

- for all packets coming from `192.168.1.0/24`
    
- when leaving through `wlan0`
    
- apply **NAT/MASQUERADE**
    

That means replacing OpenNMS’s source IP with the host’s IP on `wlan0`.

---

### Dòng 2

sudo iptables -A FORWARD -i tap0 -o wlan0 -j ACCEPT

**Tiếng Việt**  
Cho phép gói từ `tap0` đi ra `wlan0`.

**English**  
Allows packets from `tap0` to go out through `wlan0`.

---

### Dòng 3

sudo iptables -A FORWARD -i wlan0 -o tap0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

**Tiếng Việt**  
Cho phép gói phản hồi từ Internet quay lại `tap0`, nhưng chỉ với các kết nối đã được tạo từ trước.

**English**  
Allows return traffic from the Internet back to `tap0`, but only for connections that were already created.