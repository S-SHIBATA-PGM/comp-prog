$T, $X = [uint32[]][Console]::ReadLine().Split()
$A = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
[int32]$prev = $A[$zero] + $X
$sb = New-Object System.Text.StringBuilder
for ([uint32]$time = $zero; $time -le $t; $time++) {
    [int32]$curr = $A[$time]
    [int32]$diff = [Math]::Abs($curr - $prev)
    if ($diff -ge $X) {
        [void]$sb.Append($time).Append($space).Append($curr).AppendLine()
        $prev = $curr
    }
}
if ($sb.Length -gt $zero) {
    [Console]::Out.Write($sb.ToString())
}
exit 0