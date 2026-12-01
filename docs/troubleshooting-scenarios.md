
# Network Troubleshooting Scenarios

This document contains practical Windows networking troubleshooting scenarios.

## 1. No Internet Connection
**Problem:** Computer cannot access the internet.

Commands:
- `ipconfig /all`
- `ping 127.0.0.1`
- `ping 8.8.8.8`
- `tracert 8.8.8.8`

Solution: Check network adapter, default gateway and internet connectivity.

## 2. DNS Resolution Failure
**Problem:** Websites cannot open using domain names.

Commands:
- `nslookup google.com`
- `ipconfig /displaydns`
- `ipconfig /flushdns`

Solution: Verify DNS server configuration and clear DNS cache.

## 3. Incorrect IP Configuration
**Problem:** Computer receives an unexpected IP address.

Commands:
- `ipconfig /all`
- `ipconfig /release`
- `ipconfig /renew`

Solution: Check DHCP configuration and renew the IP lease.

## 4. Default Gateway Unreachable
**Problem:** Computer cannot communicate with its router.

Commands:
- `ipconfig`
- `ping [gateway-IP]`
- `route print`

Solution: Check network connection and gateway configuration.

## 5. Slow Network Connection
**Problem:** Internet connection is unusually slow.

Commands:
- `ping 8.8.8.8 -n 10`
- `tracert 8.8.8.8`
- `netstat -ano`

Solution: Investigate latency, packet loss and congestion.

## 6. DNS Cache Problems
**Problem:** Websites are not resolving correctly.

Commands:
- `ipconfig /displaydns`
- `ipconfig /flushdns`
- `nslookup example.com`

Solution: Clear DNS cache and test resolution again.

## 7. Network Adapter Issue
**Problem:** Wi-Fi or Ethernet adapter is disconnected.

Commands:
- `ipconfig /all`
- `Get-NetAdapter`
- `Get-NetIPConfiguration`

Solution: Check adapter status, cable, Wi-Fi connection and drivers.

## 8. Packet Loss
**Problem:** Network packets are being lost.

Commands:
- `ping 8.8.8.8 -n 20`
- `pathping 8.8.8.8`

Solution: Investigate network congestion and connectivity issues.

## 9. DHCP Configuration Issue
**Problem:** Computer is not receiving an expected IP address automatically.

Commands:
- `ipconfig /all`
- `ipconfig /release`
- `ipconfig /renew`

Solution: Check DHCP settings and server availability.

## 10. Website Access Failure
**Problem:** A particular website cannot be accessed.

Commands:
- `nslookup example.com`
- `ping example.com`
- `tracert example.com`

Solution: Check DNS resolution, connectivity and website availability.
