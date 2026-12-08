<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const pattern_prefix = '/^(.0){';
const pattern_suffix = '}$/';
const two = 2;
$S = trim($line);
echo (
    preg_match((pattern_prefix . intdiv(strlen($S), two) . pattern_suffix), $S)
    ? Yes
    : No
) . PHP_EOL;
exit(0);
