<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
const space = ' ';
[, $L] = array_map('intval', explode(space, trim($line)));
$line = fgets($stream);
$A = array_map('intval', explode(space, trim($line)));
fclose($stream);
echo count(
    array_filter(
        $A,
        fn(int $a): bool => $a >= $L
    )
) . PHP_EOL;
exit(0);
