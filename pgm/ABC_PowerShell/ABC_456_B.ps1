$A1 = [uint32[]][Console]::ReadLine().Split()
$A2 = [uint32[]][Console]::ReadLine().Split()
$A3 = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "fmt"  -Value ([string]"{0:F10}") -Option Constant
Set-Variable -Name "blank" -Value ([string]" ") -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "two" -Value ([uint32]2) -Option Constant
Set-Variable -Name "four" -Value ([uint32]4) -Option Constant
Set-Variable -Name "five" -Value ([uint32]5) -Option Constant
Set-Variable -Name "six" -Value ([uint32]6) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
[uint32]$cnt = $zero
$ivc = [System.Globalization.CultureInfo]::InvariantCulture
for ([uint32]$i = $zero; $i -lt $six; $i++) {
    for ([uint32]$j = $zero; $j -lt $six; $j++) {
        for ([uint32]$k = $zero; $k -lt $six; $k++) {
            $triple = [uint32[]]@($A1[$i], $A2[$j], $A3[$k])
            [Array]::Sort($triple)
            if (($triple[0] -eq $four) -and
                ($triple[1] -eq $five) -and
                ($triple[2] -eq $six)) {
                $cnt++
            }
        }
    }
}
Write-Host ([string]::Format($ivc, $fmt, $cnt / [double]($six * $six * $six)))
exit 0