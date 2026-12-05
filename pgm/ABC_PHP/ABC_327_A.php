<?php
$stream = fopen('php://stdin', 'r');
fgets($stream);
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const ab = 'ab';
const ba = 'ba';
$S = trim($line);
echo (str_contains($S, ab) || str_contains($S, ba) ? Yes : No) . PHP_EOL;
exit(0);
