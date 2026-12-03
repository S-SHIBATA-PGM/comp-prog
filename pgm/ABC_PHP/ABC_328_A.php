<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
const space = ' ';
const zero = 0;
[, $X] = array_map('intval', explode(space, trim($line)));
$line = fgets($stream);
fclose($stream);
$S = array_map('intval', explode(space, trim($line)));
echo array_sum(
    array_filter(
        $S,
        fn(int $s): bool => $s <= $X
    )
) . PHP_EOL;
exit(0);
