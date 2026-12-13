$S = [Console]::ReadLine()
Set-Variable -Name "cA" -Value ([char]'a') -Option Constant
Set-Variable -Name "cZ" -Value ([char]'z') -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$len = $S.Length
$alphaSize = $cZ - $cA + $one
$cnt = [uint32[]]::new($alphaSize)
$charIdxArr = [uint32[]]::new($len)
for ([uint32]$i = $zero; $i -lt $len; $i++) {
    $c = [char]$S[$i]
    $cIdx = $c - $cA
    $charIdxArr[$i] = $cIdx
    if (($cIdx -ge $zero) -and ($cIdx -lt $alphaSize)) {
        $cnt[$cIdx]++
    }
}
$max = $zero
for ([uint32]$i = $zero; $i -lt $alphaSize; $i++) {
    if ($cnt[$i] -gt $max) {
        $max = $cnt[$i]
    }
}
$sb = [System.Text.StringBuilder]::new($len)
for ([uint32]$i = $zero; $i -lt $len; $i++) {
    $cIdx = $charIdxArr[$i]
    if ($cnt[$cIdx] -lt $max) {
        [void]$sb.Append($S[$i])
    }
}
[Console]::Out.WriteLine($sb.toString())
exit 0