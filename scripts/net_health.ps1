# Network Troubleshooting Lab - Network Health Check
$ErrorActionPreference = "Continue"

$root = Split-Path -Parent $PSScriptRoot
$reportDir = Join-Path $root "reports"
New-Item -ItemType Directory -Path $reportDir -Force | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$report = Join-Path $reportDir "network_health_$stamp.txt"

"NETWORK HEALTH REPORT" | Out-File -FilePath $report -Encoding utf8
"Generated: $(Get-Date)" | Out-File $report -Append -Encoding utf8
"Computer: $env:COMPUTERNAME" | Out-File $report -Append -Encoding utf8

"`r`n[NETWORK ADAPTERS]" | Out-File $report -Append -Encoding utf8
Get-NetAdapter | Format-Table -AutoSize | Out-String | Out-File $report -Append -Encoding utf8

"`r`n[IP CONFIGURATION]" | Out-File $report -Append -Encoding utf8
Get-NetIPConfiguration | Format-List | Out-String | Out-File $report -Append -Encoding utf8

"`r`n[DNS CLIENT CONFIGURATION]" | Out-File $report -Append -Encoding utf8
Get-DnsClientServerAddress | Format-Table -AutoSize | Out-String | Out-File $report -Append -Encoding utf8

"`r`n[CONNECTIVITY TESTS]" | Out-File $report -Append -Encoding utf8
$targets = @("192.0.2.1", "8.8.8.8")
foreach ($target in $targets) {
    if ($target -eq "192.0.2.1") { continue } # Documentation-only TEST-NET address; not probed.
    "Ping $target" | Out-File $report -Append -Encoding utf8
    Test-Connection -ComputerName $target -Count 4 -ErrorAction SilentlyContinue |
        Format-Table -AutoSize | Out-String | Out-File $report -Append -Encoding utf8
}

"`r`n[DNS LOOKUP]" | Out-File $report -Append -Encoding utf8
try {
    Resolve-DnsName example.com -ErrorAction Stop |
        Format-Table -AutoSize | Out-String | Out-File $report -Append -Encoding utf8
} catch {
    "DNS lookup failed: $($_.Exception.Message)" | Out-File $report -Append -Encoding utf8
}

Write-Host "Health report created: $report" -ForegroundColor Green
Write-Host "Review the report before sharing; it may contain private network information."
