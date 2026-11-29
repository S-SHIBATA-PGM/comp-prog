$N = [uint32][Console]::ReadLine()
Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$receiveFrom = New-Object 'System.Collections.Generic.List[uint32][]' $N
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $receiveFrom[$i] = New-Object 'System.Collections.Generic.List[uint32]'
}
for ([uint32]$i = $one; $i -le $N; $i++) {
    $KA = [uint32[]][Console]::ReadLine().Split()
    $K = $KA[$zero]
    for ([uint32]$j = $one; $j -lt $K + $one; $j++) {
        [uint32]$dest = [uint32]$KA[$j]
        $receiveFrom[$dest - $one].Add($i)
    }
}
for ([uint32]$j = $zero; $j -lt $N; $j++) {
    [uint32]$cnt = $receiveFrom[$j].Count
    if ($cnt -eq $zero) {
        Write-Host $zero
    }
    else {
        Write-Host ("{0} {1}" -f $cnt, ($receiveFrom[$j] -join $space))
    }
}
exit 0