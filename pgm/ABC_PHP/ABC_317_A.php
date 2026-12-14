<?php
$stream = fopen('php://stdin', 'r');
const space = ' ';
const one = 1;
$line = fgets($stream);
[, $H, $X] = array_map('intval', explode(space, trim($line)));
$line = fgets($stream);
fclose($stream);
$P = array_map('intval', explode(space, trim($line)));
$position = one;
foreach ($P as $index => $p) {
    if ($H + $p >= $X) {
        $position = $index + one;
        break;
    }
}
echo $position . PHP_EOL;
exit(0);
