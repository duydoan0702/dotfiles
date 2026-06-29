---
tags:
  - linux
  - system
  - security
---
## 1. **File Access Permissions**

![[Pasted image 20260316232117.png]]

### For folder:

- **Read:** only allows using the **ls** command to view the names of objects inside the directory. If you want to see additional details such as size, permissions, owner, creation date, and so on, the directory also needs the **Execute** permission.
- **Write:** allows creating and deleting objects inside the directory.
- **Execute:** allows entering the directory using the **cd** command.
### For files:

- **Read:** allows viewing the content of the file.
- **Write:** allows modifying the content and deleting the file.
- **Execute:** allows running the file. This permission is usually assigned to executable binary files, similar to `.exe` files in Windows.

==In Linux, the **root** user has all three permissions on every object in the system.==

---

## **2. Permission Representation**

The general relationship between symbolic notation and numeric notation is as follows:

|Permission|Meaning|Numeric Value|
|---|---|---|
|rwx|Full permissions|7|
|rw-|Read and write only|6|
|r-x|Read and execute only|5|
|r--|Read only|4|
|---|No permissions|0|

---

