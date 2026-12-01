
# Network Troubleshooting Lab

A Windows-based networking troubleshooting toolkit using Batch scripting and PowerShell.

## Project Overview

This project demonstrates practical networking diagnostics and IT support troubleshooting using built-in Windows commands and PowerShell scripts.

## Features

- Network adapter information
- IP configuration diagnostics
- DNS server inspection
- Gateway connectivity testing
- Ping and traceroute testing
- DNS lookup using nslookup
- ARP and routing table inspection
- Active network connection monitoring
- Automated diagnostic report generation
- Practical troubleshooting scenarios

## Technologies

- Windows 10/11
- Command Prompt
- PowerShell
- Batch scripting
- GitHub

## Project Structure

```text
network-troubleshooting-lab/
├── scripts/
│   ├── full_diag.bat
│   └── net_health.ps1
├── docs/
│   └── troubleshooting-scenarios.md
├── LaunchNetwork.bat
└── README.md
```

## Commands Used

| Command | Purpose |
|---|---|
| ipconfig /all | Network configuration |
| ping | Connectivity testing |
| tracert | Route tracing |
| nslookup | DNS lookup |
| route print | Routing information |
| arp -a | ARP table |
| netstat -ano | Network connections |
| ipconfig /flushdns | Clear DNS cache |

## How to Run

1. Download or clone this repository.
2. Open the project on a Windows computer.
3. Navigate to the scripts folder.
4. Run the diagnostic scripts.
5. Review the generated reports.

Run scripts only on systems you are authorized to administer.

## Troubleshooting Documentation

See [Troubleshooting Scenarios](docs/troubleshooting-scenarios.md).

## Learning Outcomes

- Windows networking fundamentals
- IP addressing and DNS
- Network connectivity diagnostics
- PowerShell scripting
- IT support troubleshooting

## Project Status

Work in progress. Testing and additional diagnostic features are planned.

## Attribution

Original project: Ginet001 Windows Network Toolkit.

https://github.com/Ginet001/windows-network-toolkit

This repository retains the original project attribution and applicable licence notices.
