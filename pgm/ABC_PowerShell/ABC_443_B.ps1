$N, $K = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$age = $N - $one
$sum = $zero
while ($sum -lt $K) {
    $age += $one
    $sum += $age
}
[Console]::Out.WriteLine($age - $N)
exit 0