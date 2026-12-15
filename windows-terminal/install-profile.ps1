# Sets the PowerShell 7 directory color for `ls` to Inkwell sand (#c2b4a3),
# with no background. The PowerShell default is a blue background (`e[44;1m).
# Adds the setting to $PROFILE once. Running the script again changes nothing.

if ($PSVersionTable.PSVersion.Major -lt 7) {
    Write-Error 'This script needs PowerShell 7. $PSStyle does not exist in Windows PowerShell 5.1.'
    exit 1
}

$marker = '# Inkwell: directories in sand (#c2b4a3), no background'
$setting = '$PSStyle.FileInfo.Directory = "`e[38;2;194;180;163m"'

if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

if (Select-String -Path $PROFILE -SimpleMatch -Quiet -Pattern $marker) {
    Write-Host "The Inkwell setting is already in $PROFILE."
} else {
    Add-Content -Path $PROFILE -Value "$marker`n$setting"
    Write-Host "Added the Inkwell setting to $PROFILE. Open a new tab to see it."
}
