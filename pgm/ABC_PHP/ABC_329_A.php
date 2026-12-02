<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
$S = trim($line);
const space = ' ';
const one = 1;
$chars = str_split($S, one);
echo implode(space, $chars) . PHP_EOL;
exit(0);
