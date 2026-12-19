Import-Module ActiveDirectory

Write-Host "`n========== Sites and Services Health Check ==========" -ForegroundColor Cyan

$allDCs = Get-ADDomainController -Filter *
$partners = @()
$skipped = @()
$checked = 0

foreach ($dc in $allDCs) {

    $checked++
    Write-Host "`n[$checked/$($allDCs.Count)] Checking Domain Controller:" -ForegroundColor Cyan
    Write-Host " -> $($dc.HostName)" -ForegroundColor White

    # Step 1: DNS Resolution
    try {
        $dns = Resolve-DnsName $dc.HostName -ErrorAction Stop
        Write-Host "    ✔ DNS resolved to $($dns[0].IPAddress)" -ForegroundColor Green
    } catch {
        Write-Host "    ❌ DNS resolution FAILED" -ForegroundColor Red
        $skipped += [PSCustomObject]@{
            Server = $dc.HostName
            Issue  = "DNS resolution failed"
        }
        continue
    }

    # Step 2: Ping Test
    if (Test-Connection $dc.HostName -Count 1 -Quiet) {
        Write-Host "    ✔ Server is reachable (ping OK)" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ Ping failed (may still be OK if ICMP is blocked)" -ForegroundColor Yellow
    }

    # Step 3: ADWS Port Test
    $portTest = Test-NetConnection $dc.HostName -Port 9389 -WarningAction SilentlyContinue

    if (-not $portTest.TcpTestSucceeded) {
        Write-Host "    ❌ ADWS NOT reachable on port 9389" -ForegroundColor Red
        Write-Host "       → Possible causes: service stopped, firewall, or server offline" -ForegroundColor DarkYellow

        $skipped += [PSCustomObject]@{
            Server = $dc.HostName
            Issue  = "ADWS not reachable (port 9389)"
        }
        continue
    } else {
        Write-Host "    ✔ ADWS reachable (port 9389 open)" -ForegroundColor Green
    }

    # Step 4: Query replication
    try {
        $result = Get-ADReplicationPartnerMetadata -Target $dc.HostName -Scope Server -ErrorAction Stop
        $partners += $result
        Write-Host "    ✔ Replication data collected" -ForegroundColor Green
    } catch {
        Write-Host "    ❌ Failed to query replication data" -ForegroundColor Red
        Write-Host "       → $($_.Exception.Message)" -ForegroundColor DarkYellow

        $skipped += [PSCustomObject]@{
            Server = $dc.HostName
            Issue  = "Failed to query replication metadata"
        }
    }
}

# =========================
# Results Section
# =========================

Write-Host "`n========== Replication Results ==========" -ForegroundColor Cyan

if ($partners.Count -gt 0) {
    $partners | Select-Object Server, Partner, LastReplicationSuccess, LastReplicationResult |
    Sort-Object Server |
    Format-Table -AutoSize
} else {
    Write-Host "No replication data collected." -ForegroundColor Yellow
}

# Failures
$failures = $partners | Where-Object {$_.LastReplicationResult -ne 0}

if ($failures) {
    Write-Host "`n❌ Replication Issues Detected:" -ForegroundColor Red
    $failures | Format-Table Server, Partner, LastReplicationResult -AutoSize
} else {
    Write-Host "`n✔ No replication errors detected." -ForegroundColor Green
}

# Skipped systems
if ($skipped.Count -gt 0) {
    Write-Host "`n⚠ Systems Skipped / Issues Found:" -ForegroundColor Yellow
    $skipped | Format-Table -AutoSize
}

# Summary
Write-Host "`n========== Summary ==========" -ForegroundColor Cyan
Write-Host "Total DCs Checked : $($allDCs.Count)"
Write-Host "Successful Queries: $($partners.Count)"
Write-Host "Skipped/Problem DCs: $($skipped.Count)"

Write-Host "`nHealth check complete.`n" -ForegroundColor Cyan

