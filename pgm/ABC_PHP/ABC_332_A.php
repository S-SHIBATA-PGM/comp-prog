<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
const space = ' ';
const one = 1;
const zero = 0;
[$N, $S, $K] = array_map('intval', explode(space, trim($line)));
$P = [];
$Q = [];
for ($i = zero; $i < $N; $i++) {
    $line = fgets($stream);
    [$p, $q] = array_map('intval', explode(space, $line));
    $P[] = $p;
    $Q[] = $q;
}
fclose($stream);
$price = zero;
for ($i = zero; $i < $N; $i++) {
    $price += $P[$i] * $Q[$i];
}
echo ($price < $S ? $price + $K : $price) . PHP_EOL;
exit(0);
