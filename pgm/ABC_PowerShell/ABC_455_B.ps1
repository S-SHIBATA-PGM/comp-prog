$H, $W = [uint32[]][Console]::ReadLine().Split()
Set-Variable -Name "one" -Value ([uint32]1) -Option Constant
Set-Variable -Name "zero" -Value ([uint32]0) -Option Constant
$S = New-Object string[] $H
for ([uint32]$y = $zero; $y -lt $H; $y++) {
    $S[$y] = [Console]::ReadLine()
}
[uint32]$sum = $zero
for ([uint32]$y1 = $zero; $y1 -lt $H; $y1++) {
    for ([uint32]$y2 = $y1; $y2 -lt $H; $y2++) {
        for ([uint32]$x1 = $zero; $x1 -lt $W; $x1++) {
            for ([uint32]$x2 = $x1; $x2 -lt $W; $x2++) {
                [bool]$isSym = $true
                for ([uint32]$x = $x1; $x -le $x2; $x++) {
                    for ([uint32]$y = $y1; $y -le $y2; $y++) {
                        [uint32]$oppY = $y2 - ($y - $y1)
                        [uint32]$oppX = $x2 - ($x - $x1)
                        $c1 = [char]$S[$y][$x]
                        $c2 = [char]$S[$oppY][$oppX]
                        if ($c1 -ne $c2) {
                            $isSym = $false
                            break
                        }
                    }
                    if (-not $isSym) {
                        break
                    }
                }
                if ($isSym) {
                    $sum++
                }
            }
        }
    }
}
Write-Host $sum
exit 0