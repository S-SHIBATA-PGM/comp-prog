$N = [uint32][Console]::ReadLine()
$T = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$vals = [uint32[]]::new($N)
$ids = [uint32[]]::new($N)
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $vals[$i] = $T[$i]
    $ids[$i] = $i + $one
}
[System.Array]::Sort($vals, $ids)
$sb = [System.Text.StringBuilder]::new()
[void]$sb.Append($ids[$zero])
[void]$sb.Append($space)
[void]$sb.Append($ids[$one])
[void]$sb.Append($space)
[void]$sb.AppendLine($ids[$two])
[Console]::Out.Write($sb.ToString())
exit 0