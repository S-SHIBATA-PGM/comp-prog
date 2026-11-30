$T = [uint32][Console]::ReadLine()
Set-Variable -Name "Yes" -Value ([string]"Yes") -Option Constant
Set-Variable -Name "No" -Value ([string]"No") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
for ([uint32]$i = $zero; $i -lt $T; $i++) {
    $X1, $Y1, $R1, $X2, $Y2, $R2 = [int64[]][Console]::ReadLine().Split()
    [int64]$dx = $X1 - $X2
    [int64]$dy = $Y1 - $Y2
    [int64]$dxy2 = ($dx * $dx) + ($dy * $dy)
    [int64]$dr = $R1 + $R2
    [int64]$dr2 = $dr * $dr
    [int64]$df = $R1 - $R2
    [int64]$df2 = $df * $df
    if (($df2 -le $dxy2) -and ($dxy2 -le $dr2)) {
        Write-Host $Yes
    }
    else {
        Write-Host $No
    }
}
exit 0