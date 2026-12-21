Set-Variable -Name "Takahashi" -Value ([string]"Takahashi") -Option Constant
Set-Variable -Name "Aoki" -Value ([string]"Aoki") -Option Constant
Set-Variable -Name "Unknown" -Value ([string]"Unknown") -Option Constant
Set-Variable -Name "cr" -Value ([string]"`r") -Option Constant
Set-Variable -Name "lf" -Value ([string]"`n") -Option Constant
Set-Variable -Name "space" -Value ([string]" ") -Option Constant
Set-Variable -Name "cA" -Value ([char]'a') -Option Constant
Set-Variable -Name "cZ" -Value ([char]'z') -Option Constant
Set-Variable -Name "baseCode" -Value ([int]$cA) -Option Constant
Set-Variable -Name "alphSize" -Value (([int]$cZ - [int]$cA) + 1) `
    -Option Constant
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$delim = [string[]]@($cr, $lf, $space)
$splitOpt = [System.StringSplitOptions]::RemoveEmptyEntries
$token = [Console]::In.ReadToEnd().Split($delim, $splitOpt)
$tIdx = $zero
$tIdx++
$tIdx++
$S = [string]$token[$tIdx++]
$T = [string]$token[$tIdx++]
$Q = [uint32]$token[$tIdx++]
$tLang = [bool[]]::new($alphSize)
$aLang = [bool[]]::new($alphSize)
for ([uint32]$i = $zero; $i -lt $S.Length; $i++) {
    $cIdx = ([int][char]$S[$i]) - $baseCode
    if (($cIdx -ge $zero) -and ($cIdx -lt $alphSize)) {
        $tLang[$cIdx] = -not $tLang[$cIdx]
    }
}
for ([uint32]$i = $zero; $i -lt $T.Length; $i++) {
    $cIdx = ([int][char]$T[$i]) - $baseCode
    if (($cIdx -ge $zero) -and ($cIdx -lt $alphSize)) {
        $aLang[$cIdx] = -not $aLang[$cIdx]
    }
}
$sb = [System.Text.StringBuilder]::new()
for ([uint32]$qIdx = $zero; $qIdx -lt $Q; $qIdx++) {
    $word = [string]$token[$tIdx++]
    $doneFlg = $false
    $isTLang = $true
    $isALang = $true
    for ([uint32]$j = $zero; $j -lt $word.Length; $j++) {
        $cIdx = ([int][char]$word[$j]) - $baseCode
        if (($cIdx -ge $zero) -and ($cIdx -lt $alphSize)) {
            if ($isTLang) {
                $isTLang = $tLang[$cIdx]
            }
            if ($isALang) {
                $isALang = $aLang[$cIdx]
            }
        }
        if ((-not $isTLang) -and (-not $isALang)) {
            [void]$sb.AppendLine($Unknown)
            $doneFlg = $true
            break
        }
    }
    if (-not $doneFlg) {
        if ($isTLang -and (-not $isALang)) {
            [void]$sb.AppendLine($Takahashi)
        }
        elseif ((-not $isTLang) -and $isALang) {
            [void]$sb.AppendLine($Aoki)
        }
        else {
            [void]$sb.AppendLine($Unknown)
        }
    }
}
if ($sb.Length -gt $zero) {
    [Console]::Out.Write($sb.ToString())
}
exit 0