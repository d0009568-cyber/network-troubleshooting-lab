# Network Troubleshooting Lab — Test Results

## Test Environment
- Operating System: Windows
- Tool: Windows Command Prompt
- Network Adapter: Wi-Fi

## Tests Performed

| Test | Command | Result |
|---|---|---|
| IP Configuration | `ipconfig /all` | Successful |
| DNS Resolution | `nslookup google.com` | Successful |
| Internet Connectivity | `ping 8.8.8.8` | Successful |
| Route Tracing | `tracert 8.8.8.8` | Destination reached |
| Network Connections | `netstat -ano` | Executed |

## Diagnostic Script
The `full_diag.bat` script was executed successfully and generated a diagnostic report.

## Notes
Results reflect one test run on one Windows system. Network conditions may vary.
