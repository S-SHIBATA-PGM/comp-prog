<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const space = ' ';
const two = 2;
const three = 3;
[$X, $Y] = array_map('intval', explode(space, trim($line)));
echo (
    $X < $Y && $Y - $X <= two
    ? Yes
    : (
        $X > $Y && $X - $Y <= three
        ? Yes
        : No
    )
) . PHP_EOL;
exit(0);
