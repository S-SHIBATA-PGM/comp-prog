<?php
$stream = fopen('php://stdin', 'r');
fgets($stream);
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const space = ' ';
const zero = 0;
$A = array_map('intval', explode(space, trim($line)));
echo (
    array_all(
        $A,
        static fn(int $a): bool => $a === $A[zero]
    )
    ? Yes
    : No
) . PHP_EOL;
exit(0);
