$N, $M = [uint32[]][Console]::ReadLine().Split()
$F = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "Yes" -Value ([string]"Yes") -Option Constant
Set-Variable -Name "No" -Value ([string]"No") -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$set = New-Object System.Collections.Generic.HashSet[int64]
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    [void]$set.Add($F[$i])
}
$cnt = $set.Count
if ($cnt -eq $N) {
    Write-Host $Yes
}
else {
    Write-Host $No
}
if ($cnt -eq $M) {
    Write-Host $Yes
}
else {
    Write-Host $No
}
exit 0