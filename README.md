# Windows Server 2025 Active Directory Homelab

## Overview
A virtualized enterprise Active Directory environment built in VirtualBox to practice core IT Support and System Administration tasks, including domain deployment, PowerShell user provisioning, and Group Policy (GPO) enforcement.

## Lab Topology
* **Hypervisor:** Oracle VirtualBox (Isolated Internal Network: `adlab` — `10.10.10.0/24`)
* **Domain Controller (`DC01`):** Windows Server 2025 Standard (Desktop Experience) — Static IP `10.10.10.10` (AD DS, DNS)
* **Client Workstation (`WS01`):** Windows 11 Enterprise — Static IP `10.10.10.21`, DNS `10.10.10.10`
* **Domain:** `corp.internal`

## Key Tasks Implemented
* **Infrastructure Setup:** Configured static IPv4 addressing, installed AD DS and DNS roles, and promoted `DC01` to a forest root Domain Controller.
* **Endpoint Management:** Joined `WS01` to `corp.internal` and verified domain authentication.
* **Automated User Provisioning:** Created departmental OUs (`HR`, `Finance`, `IT`) and wrote a PowerShell script to bulk-create domain user accounts.
* **Group Policy (GPO):** Created and linked a `Block Control Panel` GPO to the `HR` OU and verified enforcement on `WS01` using `gpupdate /force`.

## Issues Troubleshooted
* **VirtualBox UEFI Black Screen:** Resolved a Hyper-V paravirtualization hang on Windows 11 using `VBoxManage setextradata`.
* **Duplicate NetBIOS Name:** Identified and resolved a computer name conflict during the `WS01` domain join.
* **Domain vs. Local Login:** Resolved local/domain account ambiguity by authenticating with UPN (`Administrator@corp.internal`) and NetBIOS (`CORP\Administrator`) formats.

## Screenshots

### 1. Active Directory OUs & Users (DC01)
![ADUC Structure](01-aduc.png)

### 2. Automated User Provisioning (PowerShell)
![PowerShell Script](02-powershell.png)

### 3. Group Policy Configuration (DC01)
![GPO Management](05-gpo.png)

### 4. Domain Login & Policy Update (WS01)
![Domain Verification](04-whoami.png)

### 5. GPO Enforcement (WS01)
![Control Panel Blocked](03-gpo-blocked.png)
