Set-Variable -Name "Yes" -Value ([string]"Yes") -Option Constant
Set-Variable -Name "No" -Value ([string]"No") -Option Constant
Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "three" -Value ([uint32]3) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $blank)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$idx = $zero
$N = [uint32]$token[$idx++]
$matSize = $N * $N
$C = [int64[]]::new($matSize)
for ([uint32]$i = $zero; $i + $one -lt $N; $i++) {
    for ([uint32]$j = $i + $one; $j -lt $N; $j++) {
        [int64]$val = [int64]$token[$idx++]
        $C[$i * $N + $j] = $val
    }
}
[bool]$found = $false
for ([uint32]$i = $zero; $i + $two -lt $N; $i++) {
    for ([uint32]$j = $i + $one; $j + $one -lt $N; $j++) {
        for ([uint32]$k = $j + $one; $k -lt $N; $k++) {
            [int64]$costAC = $C[$i * $N + $k]
            [int64]$costAB = $C[$i * $N + $j]
            [int64]$costBC = $C[$j * $N + $k]
            if ($costAC -gt ($costAB + $costBC)) {
                $found = $true
                break
            }
        }
        if ($found) {
            break
        }
    }
    if ($found) {
        break
    }
}
if ($found) {
    Write-Host $Yes
}
else {
    Write-Host $No
}
exit 0