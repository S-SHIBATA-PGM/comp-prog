$H, $W = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$rowVals = New-Object uint32[] $W
for ([uint32]$y = $zero; $y -lt $H; $y++) {
    [uint32]$verticalCnt = $zero
    if ($y -gt $zero) { $verticalCnt++ }
    if (($y + $one) -lt $H) { $verticalCnt++ }
    for ([uint32]$x = $zero; $x -lt $W; $x++) {
        [uint32]$cnt = $verticalCnt
        if ($x -gt $zero) { $cnt++ }
        if (($x + $one) -lt $W) { $cnt++ }
        $rowVals[$x] = $cnt
    }
    Write-Host ($rowVals -join $space)
}
exit 0