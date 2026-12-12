<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const space = ' ';
[$A, $B] = array_map('intval', explode(space, trim($line)));
echo pow($A, $B) + pow($B, $A) . PHP_EOL;
exit(0);
