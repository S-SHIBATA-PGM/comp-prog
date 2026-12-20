<?php
$stream = fopen('php://stdin', 'r');
fgets($stream);
$line = fgets($stream);
fclose($stream);
const space = ' ';
const one = 1;
const zero = 0;
$P = array_map('intval', explode(space, trim($line)));
$max = max($P);
$cnt = zero;
foreach ($P as $p) {
    if ($p === $max) {
        $cnt++;
    }
}
$first = $P[zero];
echo (
    $first !== $max || ($first === $max && $cnt > one)
    ? $max - $first + one
    : zero
) . PHP_EOL;
exit(0);
