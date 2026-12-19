$N, $K = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "ten" -Value ([uint32]10) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$cnt = $zero
for ([uint32]$i = $zero; $i -le $N; $i++) {
    $cur = $i
    $digitSum = $zero
    while ($cur -gt $zero) {
        $digitSum += ($cur % $ten)
        $cur = [Math]::Truncate($cur / $ten)
    }
    if ($digitSum -eq $K) {
        $cnt += $one
    }
}
[Console]::Out.WriteLine($cnt)
exit 0