# Troubleshooting Scenarios

Use these as guided checks. Commands are diagnostic; they do not automatically repair configuration.

## 1. No internet access
- Run `ipconfig /all`.
- Ping the default gateway.
- Ping `8.8.8.8`.
- If gateway works but public IP does not, investigate router/WAN connectivity or network policy.

## 2. DNS resolution failure
- Run `nslookup example.com`.
- Compare with `ping 8.8.8.8`.
- If IP connectivity works but name lookup fails, investigate DNS configuration.

## 3. Incorrect IP configuration
- Run `ipconfig /all`.
- Check IPv4 address, subnet mask, default gateway, and DHCP status.
- Do not assign a static address unless the network administrator provides the correct values.

## 4. Default gateway unreachable
- Identify the default gateway using `ipconfig`.
- Run `ping <gateway-address>`.
- Check Wi-Fi/Ethernet connection, adapter status, and local network policy.

## 5. Slow connection
- Run repeated pings to the gateway and a known public endpoint.
- Compare latency and packet loss.
- Consider Wi-Fi signal, congestion, VPN, and background downloads.

## 6. DNS cache investigation
- Run `ipconfig /displaydns`.
- If authorized, clear the cache with `ipconfig /flushdns`.
- Re-test using `nslookup`.

## 7. Network adapter issue
- Run `Get-NetAdapter` in PowerShell.
- Check whether the intended adapter is Up.
- Check cable/Wi-Fi state and driver status.

## 8. Packet loss
- Run `ping -n 20 <gateway-address>`.
- Compare with a public endpoint.
- Use `pathping <destination>` for a longer path analysis.

## 9. DHCP configuration issue
- Run `ipconfig /all`.
- Check DHCP Enabled, lease details, and address assignment.
- Do not release/renew a managed connection without considering business impact.

## 10. Website access failure
- Run `nslookup <domain>`.
- Test another website and another browser.
- Check proxy, VPN, firewall, and certificate/time settings.

## Useful commands
```powershell
ipconfig /all
ping 8.8.8.8
nslookup example.com
tracert example.com
route print
arp -a
netstat -ano
Get-NetAdapter
Get-NetIPConfiguration
```
