#-----------------------------------------------------------
# Author:       : kittykrat
# FileName      : helper.ps1
# Version       : 1.0
# Revision      : 
# Created       : 2026-12-31
# Last Updated  : 2026-12-31
# Description   : Helper script designed to work along with the template to add logging and other utilities to your main script.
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
$Stats = [ordered]@{"Errors"=0; "Warnings"=0}

#-----------------------------------------------------------
# FUNCTIONS
#-----------------------------------------------------------


#-----------------------------------------------------------
# SCRIPT BEGINS
#-----------------------------------------------------------


Add-LogEntry "INFO" "Script has successfully completed."
