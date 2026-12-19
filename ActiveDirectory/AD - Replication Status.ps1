(Get-ADDomainController -Filter *).Name
repadmin /replsummary
repadmin /showrepl /errorsonly

DCDIAG /TEST:DNS /V /E

Test-NetConnection dcreno –port 135
Get-ADReplicationPartnerMetadata -Target DCRENO.headquarters.newcenturyhealth.com
Get-ADReplicationPartnerMetadata -Target DCBREA.headquarters.newcenturyhealth.com
Get-ADReplicationPartnerMetadata -Target DCCA.headquarters.newcenturyhealth.com
Get-ADReplicationPartnerMetadata -Target DCVEGAS.headquarters.newcenturyhealth.com
Get-ADReplicationPartnerMetadata -Target DCNV1.headquarters.newcenturyhealth.com

Start-ADSyncSyncCycle -PolicyType Delta

