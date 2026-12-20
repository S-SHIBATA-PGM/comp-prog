Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "three" -Value ([uint32]3) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $space)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$idx = $zero
$Q = [uint32]$token[$idx++]
$isPlaying = $false
$vol = $zero
$sb = [System.Text.StringBuilder]::new()
for ([uint32]$i = $zero; $i -lt $Q; $i++) {
    $A = [uint32]$token[$idx++]
    if ($A -eq $one) {
        $vol += $one
    }
    elseif ($A -eq $two) {
        if ($one -le $vol) {
            $vol -= $one
        }
    }
    else {
        $isPlaying = -not $isPlaying
    }
    if ($isPlaying -and ($vol -ge $three)) {
        [void]$sb.AppendLine("Yes")
    }
    else {
        [void]$sb.AppendLine("No")
    }
}
[Console]::Out.Write($sb.ToString())
exit 0