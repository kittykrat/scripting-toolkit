<#
.SYNOPSIS
  A brief description of what the script does.
.DESCRIPTION
  A detailed description of the script's logic, prerequisites, and intent.
.PARAMETER Example
  The example property where it will do specified action
.EXAMPLE
  .\gather_failed_logins.ps1 -Property "Example" -Verbose
.NOTES
  Author: YOUR NAME HERE
  Date: 2026-12-04
#>

$ErrorActionPreference = "Stop"

$Stats = [ordered]@{"Errors"=0; "Warnings"=0}

Function Add-LogEntry($Level, $Message)
{
  $LogMessage = "$(Get-Timestamp) ${Level}: $Message"
  Add-Content -Path $LogFfile -Value $LogMessage
  Switch ($Level) {
  "WARNING" { $Stats["Warnings"]++ ; Break}
  "ERROR" { $Stats["Errors"]++ ; Break}
  }
}

# Used to get formatted timestamp to use in logfile
Function Get-TimeStamp
{
  Return "[{0:MM/dd/yy} {0:HH:mm:ss}]" -f (Get-Date)
}

#Opens a file dialog to select a CSV file
Function Get-FileName($InitialDirectory)
{
  [System.Reflection.Assembly]::LoadWithPartialName("System.windows.forms") | Out-Null
  $OpenFileDialog = New-Object System.Windows.Forms.OpenFileDialog
  $OpenFileDialog.InitialDirectory = $InitialDirectory
  $OpenFileDialog.Filter = "CSV (*.csv)| *.csv"
  $OpenFileDialog.ShowDialog() | Out-Null
  $OpenFileDialog.FileName
}

#Loads the CSV into table
Function ImportCSV($CSVPath)
{
  Try
  {
    $ADUsers = Import-CSV $CSVPath
    $NumberOfUsers = $ADUsers.Count
    $Sample = $ADUsers[0]
    $Confirmation = Read-Host "`nLooks like that CSV file contains $NumberofUsers users in the following format: `n`n$Sample`n`nAre you sure you want to proceed? YES/NO"
  }
  Catch {
    $ErrorMessage = $_.Exception.Message
    Add-LogEntry "ERROR" "An error occured while importing the CSV file : $ErrorMessage"
    exit
  }
  If ($Confirmation -ne 'YES')
  {
    Add-LogEntry "INFO" "User aborted the execution of the script."
    exit
  }
return $ADUsers  
}

# If no LogFile was name was defined, set LogFile name
$now = Get-Date -Format "yyyy-dd-MM_hh-mm-ss"
If (!Logfile) { $LogFile = "$PSScriptRoot\$now.log" }

Set-Content -Path $LogFile -Value "$(Get-TimeStamp) INFO: User $env:Username running the script from $env:computername"

###########################
### BEGINNING OF SCRIPT ###
###########################

If ($CSV -and (Test-Path $CSV)) {
  $ADUsers = ImportCSV($CSV)
  Add-LogEntry "INFO" "Working with $CSV."
  $RequestUsers = 1
}
Else {
  Write-Host "No valid CSV was specified. Please select a valid CSV"
  If ($ValidCSV = Get-Filename($PSSCriptRoot)) {
    $ADUsers = ImportCSV $ValidCSV
    Add-Content -Path $LogFile -Value "$(Get-Timestamp) INFO: Working with $ValidCSV."
  }
  Else {
    Add-Content -Path $LogFile -Value "$(Get-TimeStamp) ERROR: No valid CSV was presented. Exiting."
    Write-Host "ERROR: No valid CSV was presented. Exiting."
    exit
  }
}

If ($RequestUsers = 1) {

} 
Else {
  Add-LogEntry "INFO" "No actions were requested. No modifications were made."
}
#####################
### END OF SCRIPT ###
#####################

Write-Host "`n`n############# `n### SUMMARY ###`n###############`n`n"
$Stats
Add-LogEntry "INFO" "Script has successfully completed."
