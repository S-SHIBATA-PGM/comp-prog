Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $blank)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$idx = $zero
$idx = $zero
$H = [uint32]$token[$idx++]
$W = [uint32]$token[$idx++]
$Q = [uint32]$token[$idx++]
$sb = [System.Text.StringBuilder]::new()
for ([uint32]$i = $zero; $i -lt $Q; $i++) {
    $query = [uint32]$token[$idx++]
    $RC = [uint32]$token[$idx++]
    if ($query -eq $one) {
        [void]$sb.AppendLine($rc * $W)
        $H -= $rc
    }
    else {
        [void]$sb.AppendLine($rc * $H)
        $W -= $rc
    }
}
[Console]::Out.Write($sb.ToString())
exit 0