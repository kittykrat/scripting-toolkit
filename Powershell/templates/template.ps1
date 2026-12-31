#-----------------------------------------------------------
# Author:       : kittykrat
# FileName      : template.ps1
# Version       : 1.0
# Revision      : 
# Created       : 2026-12-31
# Last Updated  : 2026-12-31
# Description   : 
#               :
# Remarks       : 
# Syntax        : 
#-----------------------------------------------------------

[CmdletBinding()]
param (
  [string]$LogFile
)

#-----------------------------------------------------------
# INITIALIZATION & DECLARATIVES
#-----------------------------------------------------------

$ErrorActionPreference = "Stop"
$script:Stats = [ordered]@{
          Errors = 0
        Warnings = 0 
}
. "$PSScriptRoot\tools\helper.ps1"
$LogFile = $script:LogFile

Add-LogEntry 'INFO' "Starting as $env:USERNAME on $env:COMPUTERNAME"

#-----------------------------------------------------------
# FUNCTIONS
#-----------------------------------------------------------


#-----------------------------------------------------------
# SCRIPT BEGINS
#-----------------------------------------------------------


#-----------------------------------------------------------

$RunStats = $script:Stats
Write-Host "`n`n"

Add-LogEntry 'INFO' "Template.ps1 has successfully completed."
