<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
const space = ' ';
const one = 1;
[$M, $D] = array_map('intval', explode(space, trim($line)));
$line = fgets($stream);
fclose($stream);
[$y, $m, $d] = array_map('intval', explode(space, trim($line)));
$d += one;
if ($d > $D) {
    $d -= $D;
    $m += one;
}
if ($m > $M) {
    $m -= $M;
    $y += one;
}
echo implode(space, [$y, $m, $d]) . PHP_EOL;
exit(0);
