Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "cPeriod" -Value ([char]'.') -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $space)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$idx = $zero
$N = [uint32]$token[$idx++]
$S = [string[]]::new($N)
$lenArr = [int[]]::new($N)
$maxLen = $zero
for ([int32]$i = $zero; $i -lt $N; $i++) {
    $curStr = $token[$idx++]
    $curLen = $curStr.Length
    $S[$i] = $curStr
    $lenArr[$i] = $curLen
    if ($curLen -gt $maxLen) {
        $maxLen = $curLen
    }
}
$sb = [System.Text.StringBuilder]::new()
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $sVal = $S[$i]
    $sLen = $lenArr[$i]
    $padCnt = ($maxLen - $sLen) / $two
    $border = [string]::new($cPeriod, $padCnt)
    [void]$sb.Append($border)
    [void]$sb.Append($sVal)
    [void]$sb.AppendLine($border)
}
[Console]::Out.Write($sb.ToString())
exit 0