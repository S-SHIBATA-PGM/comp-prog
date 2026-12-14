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
$juiceAvail = [bool[]]::new($M)
for ([uint32]$k = $zero; $k -lt $M; $k++) {
    $juiceAvail[$k] = $true
}
$sb = [System.Text.StringBuilder]::new()
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $L = [uint]$token[$idx++]
    $drink = $false
    $chosenDrink = $zero
    for ([uint]$j = $zero; $j -lt $L; $j++) {
        $X = [uint32]$token[$idx++]
        $jIdx = $X - $one
        if ($juiceAvail[$jIdx] -and (-not $drink)) {
            $juiceAvail[$jIdx] = $false
            $drink = $true
            $chosenDrink = $X
        }
    }
    if ($drink) {
        [void]$sb.AppendLine($chosenDrink)
    }
    else {
        [void]$sb.AppendLine($zero)
    }
}
[Console]::Out.Write($sb.ToString())
exit 0