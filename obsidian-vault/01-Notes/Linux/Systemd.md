---
tags:
  - linux
  - server
---
## **what is Systemd ?**
- Systemd is a system and service manager for the Linux operating system. It is the first program started after Kernel load ( with PID 1) and responsible for iniialzing and managing all other precesses and services on the computer.

## **Mail functions of systemd**
- Init System: controls the entire boot process of the server.
- Service management: Allows starting , stopping, or restaring background services ( daemons).
- Parallel boot: Speed up computer startup by running multiple service at the same time instead of waiting for each one.
- Resource management: Use Linux ==cgroups== to monitor and limit the resources ( CPU, RAM ) that a servive can use.
- Logging: Comes with ==journald== to centrally manage all system and service logs.
## **basic strucutre: Unit**
- Every resource that systemd mangages is call a ==Unit==. Common unit types include:
	- ==.service== : Manage services (eg: web server, database).
	- ==.timer==: Schedule a task to tun
	- ==.mount==: Manage drive mount points.
	- ==.target:== Group units to reach a certain system state (e.g. multi-user mode).

> [!NOTE]
> To interact with ==systemd==, users mainly use the ==systemctl== command.
