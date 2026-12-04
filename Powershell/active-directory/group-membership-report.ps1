$QueryUser = Read-Host -Prompt "Enter the name of the user"
Get-AdUser -Filter "Name -Like '*$QueryUser*'" -Properties Name, SamAccountName, Department, Enabled, Lockedout, Memberof `
| Select-Object Name, SamAccountName, Department, Enabled, @{Name = 'Total Groups'; Expression = {($_.Memberof).Count} }, @{ Name = 'Groups'; Expression = {($_.Memberof) -replace '^CN=|,.*$'} } `
| Format-Table -AutoSize
