# ---- Check Disk Script ---

$Drives = Get-PSDrive -PSProvider FileSystem


Write-Host "Disk Space Report"
Write-Host "=================="
Write-Host ""

#Looping through the file system drives
foreach ($drive in $Drives) {
  Write-Host "Drive: $($drive.Name)"
  Write-Host " Free Space: $($drive.Free) bytes"
  Write-Host " Used Space: $($drive.Used) bytes"
  Write-Host ""
}
