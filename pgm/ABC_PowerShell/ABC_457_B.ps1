Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delims = [string[]]@($cr, $lf, $blank)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$tokens = [Console]::In.ReadToEnd().Split($delims, $splitOpt)
$idx = $zero
$N = $tokens[$idx++]
$cnt = $tokens.Count
$X = $tokens[$cnt - $two]
$Y = $tokens[$cnt - $one]
$targetRowIdx = $X - $one
$targetColIdx = $Y - $one
[uint32[]]$arr = $null
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    [uint32]$L = $tokens[$idx++]
    if ($i -eq $targetRowIdx) {
        $row = New-Object uint32[] $L
        for ([uint32]$j = $zero; $j -lt $L; $j++) {
            $row[$j] = [uint32]$tokens[$idx++]
        }
        $arr = $row
    }
    else {
        $idx += $L
    }
}
Write-Host ($arr[$targetColIdx])
exit 0