Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delims = [string[]]@($cr, $lf, $blank)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$tokens = [Console]::In.ReadToEnd().Split($delims, $splitOpt)
$idx = $zero
$N = $tokens[$idx++]
$M = $tokens[$idx++]
$cntA = New-Object int32[] $M
$cntB = New-Object int32[] $M
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $a = $tokens[$idx++]
    $b = $tokens[$idx++]
    $cntA[$a - $one]++
    $cntB[$b - $one]++
}
$sb = New-Object System.Text.StringBuilder
for ([uint32]$i = $zero; $i -lt $M; $i++) {
    $diff = $cntB[$i] - $cntA[$i]
    [void]$sb.AppendLine($diff)
}
[Console]::Out.Write($sb.ToString())
exit 0