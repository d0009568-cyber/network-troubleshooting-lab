# Network Troubleshooting Lab

A Windows-focused network diagnostics toolkit for collecting network configuration, testing connectivity, and documenting common troubleshooting workflows.

## Features
- Collects IP configuration, DNS cache summary, routing table, ARP table, active connections, gateway reachability, public DNS reachability, DNS resolution, and a traceroute.
- PowerShell health check for adapter status, IP/DNS configuration, and connectivity checks.
- Creates timestamped reports under `reports/`.
- Includes practical troubleshooting scenarios and a test checklist.

## Requirements
- Windows 10 or Windows 11
- Built-in Command Prompt and Windows PowerShell
- No third-party packages required

## Quick start
1. Download or clone this repository.
2. Open the project folder.
3. Run `scripts\full_diag.bat` (double-click it).
4. Find the generated report in the `reports` folder.
5. To run the optional PowerShell check, open PowerShell in the project folder and run:
   `powershell -NoProfile -ExecutionPolicy Bypass -File ".\scripts\net_health.ps1"`

   The execution-policy option applies only to this process invocation; it does not change the machine-wide policy. If your organization manages script execution, follow its policy instead.

## Reports and privacy
Reports can contain private network details (local IP addresses, adapter names, DNS servers, hostnames, and connection information). Review and redact reports before sharing them. The `reports/` folder is ignored by Git by default.

## Project structure
```text
network-troubleshooting-lab/
├── scripts/
│   ├── full_diag.bat
│   └── net_health.ps1
├── docs/
│   ├── troubleshooting-scenarios.md
│   └── test-results-template.md
├── reports/
│   └── .gitkeep
├── .gitignore
├── LICENSE
└── README.md
```

## Limitations
This toolkit collects diagnostic information; it does not automatically repair network settings. Some tests may fail because of firewall rules, VPNs, captive portals, or network policies. A failed ping alone does not prove that internet access is unavailable.

## Attribution
This is a learning project. If you adapt code from another repository, retain that project's copyright and license notices and clearly credit the original author. The scripts in this package are provided as the project's own concise implementation.

## Suggested resume description
Built a Windows network diagnostics toolkit using Batch and PowerShell to collect IP configuration, inspect network adapters, and test gateway, DNS, and internet connectivity; documented troubleshooting scenarios and report-handling practices.
