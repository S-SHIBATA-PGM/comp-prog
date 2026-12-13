<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const space = ' ';
const zero = 0;
[$N, $M, $P] = array_map('intval', explode(space, trim($line)));
$num = zero;
$day = zero;
while ($day < $N) {
    $day = $M + $num * $P;
    if ($day > $N) {
        break;
    }
    $num++;
}
echo $num . PHP_EOL;
exit(0);
