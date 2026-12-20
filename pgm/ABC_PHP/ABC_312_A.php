<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const arr = [
    'ACE',
    'BDF',
    'CEG',
    'DFA',
    'EGB',
    'FAC',
    'GBD',
];
$S = trim($line);
echo (in_array($S, arr, true) ? Yes : No) . PHP_EOL;
exit(0);
