$N = [uint32][Console]::ReadLine()
$S = [string[]][Console]::ReadLine().Split()
$sb = New-Object System.Text.StringBuilder ([int32]$N)
Set-Variable -Name "cTwo" -Value ([char]'2') -Option Constant
Set-Variable -Name "cThree" -Value ([char]'3') -Option Constant
Set-Variable -Name "cFour" -Value ([char]'4') -Option Constant
Set-Variable -Name "cFive" -Value ([char]'5') -Option Constant
Set-Variable -Name "cSix" -Value ([char]'6') -Option Constant
Set-Variable -Name "cSeven" -Value ([char]'7') -Option Constant
Set-Variable -Name "cEight" -Value ([char]'8') -Option Constant
Set-Variable -Name "cNine" -Value ([char]'9') -Option Constant
Set-Variable -Name "d" -Value ([int32][char]'d') -Option Constant
Set-Variable -Name "g" -Value ([int32][char]'g') -Option Constant
Set-Variable -Name "j" -Value ([int32][char]'j') -Option Constant
Set-Variable -Name "m" -Value ([int32][char]'m') -Option Constant
Set-Variable -Name "p" -Value ([int32][char]'p') -Option Constant
Set-Variable -Name "t" -Value ([int32][char]'t') -Option Constant
Set-Variable -Name "w" -Value ([int32][char]'w') -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
for ([uint32]$i = $zero; $i -lt $N; $i++) {
    $word = [string]$S[$i]
    [int32]$chCode = [int32][char]$word[0]
    if ($chCode -lt $d) {
        [void]$sb.Append($cTwo)
    }
    elseif ($chCode -lt $g) {
        [void]$sb.Append($cThree)
    }
    elseif ($chCode -lt $j) {
        [void]$sb.Append($cFour)
    }
    elseif ($chCode -lt $m) {
        [void]$sb.Append($cFive)
    }
    elseif ($chCode -lt $p) {
        [void]$sb.Append($cSix)
    }
    elseif ($chCode -lt $t) {
        [void]$sb.Append($cSeven)
    }
    elseif ($chCode -lt $w) {
        [void]$sb.Append($cEight)
    }
    else {
        [void]$sb.Append($cNine)
    }
}
Write-Host $sb.ToString()
exit 0