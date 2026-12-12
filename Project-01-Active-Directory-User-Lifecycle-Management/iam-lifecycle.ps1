# Read-only review of the final JML state in the fictional lab
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
$base = 'OU=Horizon Technologies,DC=corp,DC=example,DC=test'
$users = Get-ADUser -Filter * -SearchBase $base -Properties Department,MemberOf
$report = foreach ($user in $users) {
    $groups = @(foreach ($dn in $user.MemberOf) {
        (Get-ADGroup -Identity $dn).Name
    })
    [pscustomobject]@{
        Name = $user.Name
        Department = $user.Department
        Enabled = $user.Enabled
        SecurityGroups = if ($groups.Count) { ($groups | Sort-Object) -join ', ' } else { 'No additional groups' }
    }
}
if (-not $report) { throw 'No accounts returned. Verify the lab search base.' }
$report | Format-Table -Wrap -AutoSize
$file = Join-Path $PSScriptRoot ("review-{0:yyyyMMdd-HHmmss}.csv" -f (Get-Date))
$report | Export-Csv -Path $file -NoClobber -NoTypeInformation -Encoding UTF8
Write-Output $file
