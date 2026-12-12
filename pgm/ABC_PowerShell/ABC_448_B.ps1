Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $blank)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$idx = $zero
$N = [uint32]$token[$idx++]
$M = [uint32]$token[$idx++]
$C = [int32[]]::new($M)
for ([int]$i = $zero; $i -lt $M; $i++) {
    $C[$i] = [uint32]$token[$idx++]
}
$sum = $zero
for ([int]$i = $zero; $i -lt $N; $i++) {
    $A = [uint32]$token[$idx++]
    $B = [uint32]$token[$idx++]
    $pos = $A - $one
    $assigned = [Math]::Min($B, $C[$pos])
    $sum += [Math]::Min($B, $C[$pos])
    $C[$pos] -= $assigned
}
[Console]::Out.WriteLine($sum)
exit 0