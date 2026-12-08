$H, $W = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "sharp" -Value ([string]"#") -Option Constant
Set-Variable -Name "period" -Value ([string]".") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$topBottom = [string]::new($sharp, [int]$W)
$middle = ""
if ($W -eq $one) {
    $middle = $sharp
}
elseif ($W -eq $two) {
    $middle = $sharp + $sharp
}
else {
    $len = $W - $two
    $middle = $sharp + [string]::new($period, $len) + $sharp
}
$sb = New-Object System.Text.StringBuilder
$lastRow = $H - $one
for ([uint32]$i = $zero; $i -lt $H; $i++) {
    if (($i -eq $zero) -or ($i -eq $lastRow)) {
        [void]$sb.AppendLine($topBottom)
    }
    else {
        [void]$sb.AppendLine($middle)
    }
}
if ($sb.Length -gt $zero) {
    [Console]::Out.Write($sb.ToString())
}
exit 0