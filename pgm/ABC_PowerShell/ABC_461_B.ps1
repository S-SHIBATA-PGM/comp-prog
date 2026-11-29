$N = [uint32][Console]::ReadLine()
$A = [uint32[]][Console]::ReadLine().Split()
$B = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "Yes" -Value ([string]"Yes") -Option Constant
Set-Variable -Name "No" -Value ([string]"No") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
[bool]$isAllMatch = $true
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    [uint32]$idx = $A[$i] - $one
    if ($B[$idx] -ne $i + $one) {
        $isAllMatch = $false
        break
    }
}
if ($isAllMatch) {
    Write-Host $Yes
}
else {
    Write-Host $No
}
exit 0