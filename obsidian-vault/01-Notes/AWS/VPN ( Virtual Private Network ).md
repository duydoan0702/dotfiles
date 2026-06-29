---
tags:
  - AWS
  - cloud
  - network
---
[[Wireguard]]
[[IPSec]]
## **What is VPN ?**
- VPN (Virtual Private Network) is a service that creates an encrypted and secure connection between your device (computer, phone) and the internet. It acts as a digital "tunnel" that helps protect personal data from hackers, internet service providers (ISPs) and third parties.
- Target:
	- Confidential : Encrypt data so that outsiders cannot read it.
	- Integrity: ensure data is not modifi on transmission
	- Authentication: Correct authentication of client/server or site/site.
## **How a VPN works ?**
![[Pasted image 20260414221233.png]]

## **What is VPN site to site?**
- VPN Site-to-Site is a secure connectivity solution that links the entire internal network of two or more different location over the internet. Instead of installing software on each individual device, this connection is established directly ==between endpoint devices such as routers or firewalls==.
> Client-to-Site VPN: connect form client device (VPN client ) to site ( VPN Sever / VPN gateway: firewall, route, server VPN ).

![[Pasted image 20260414223729.png]]


## **What is Wireguard ?**
- WireGuard is a modern, open source virtual private network (VPN) protocol designed to replace legacy standards such as ==IPsec== and ==OpenVPN== with a combination of superior speed, strong security, and a minimalist architecture.

|Feature|WireGuard|OpenVPN|IPsec (IKEv2)|
|---|---|---|---|
|**Codebase Size**|~4,000 lines (Minimal)|~600,000 lines (Bulky)|~400,000 lines (Complex)|
|**Performance**|Extremely Fast|Moderate|Fast|
|**Connection Speed**|Near-instant|Slow (2-10 seconds)|Fast|
|**Security/Crypto**|Modern (ChaCha20, Poly1305)|Diverse (AES, RSA, etc.)|Diverse (AES, etc.)|
|**Ease of Audit**|Very High (Low complexity)|Low (High complexity)|Low (High complexity)|
|**Battery Life**|Excellent (Efficient)|Poor (Heavy resource use)|Good|
|**Roaming Support**|Built-in (Seamless)|Poor (Requires reconnect)|Good (MOBIKE)|
|**Stealth/Obfuscation**|Low (Easily detected)|High (Can mimic HTTPS)|Moderate|
|**State**|Stateless (Silent when idle)|Stateful (Keep-alive pings)|Stateful|
