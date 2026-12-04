$CutoffDate = (Get-Date).AddDays(-80)
Get-ADUser -Filter "LastLogonDate -le '$CutoffDate'" -Properties LastLogonDate, Enabled, Name `
| Where-Object { $_.Name -notlike 'administrator*' -and $_.Name -notlike 'EXAMPLE'} `
| Where-Object -Property Enabled -eq True `
| Select-Object Name, SamAccountName, Department, Enabled, LockedOut, @{ Name = 'Days Inactive'; Expression = {((Get-Date) - $_.LastLogonDate).Days} }, LastLogonDate `
#| Select-Object -First 20 
| Sort-Object -Property 'Days Inactive' -Descending
| Format-Table -AutoSize
