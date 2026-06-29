---
tags:
  - "#server"
  - network
---
## **What is Proxy Server?**
- A **proxy server** is a system or router that provides a gateway between users and the internet. Therefore, it helps prevent cyber attackers from entering a private network. It is a server, referred to as an “intermediary” because it goes between end-users and the web pages they visit online.
- It hides your IP address, adds a layer of security, and helps control what data comes in and out of your network.
![[Pasted image 20260308214721.png]]

## **How a Proxy Works**
- Because a proxy server has its own IP address, it acts as a go-between for a computer and the internet. Your computer knows this address, and when you send a request on the internet, it is routed to the proxy, which then gets the response from the web server and forwards the data from the page to your computer’s browser, like Chrome, Safari, Firefox, or Microsoft Edge.

## **Compare Reverse Proxy with Load Balancer**

### Reverse Proxy
- **Definition:** Proxy receive requests from users and forward them to internal servers, often used for load balancing and security.
-  **Application:** Distribute traffic, protect web servers, improve peformance, prevent DDos attacks.
- **Tools/Pratical application:** Nginx, HAProxy, Treafik ( tools used for load distribution and web server security).
### [[Load Balancer]]
- **Definition:** Load Balancer is system that helps distibute traffic to multiple backend servers to ensure high performance and availability.
- Popular Load Balancing methods:
	- **Round Robin:** Send requests to each server in turn.
	- **Least Connections:** Send requests to the server with the fewest connections.
	- **IP Hash:** Redirects fixed clients to the same server based on IP address.
	- **Weighted Load Balancing**: Phân bổ dựa trên trọng số từng server.
- **Tools/Practical application:** AWS Elastic Load Balancer, Nginx, HAProxy.

![[Pasted image 20260309110307.png]]
