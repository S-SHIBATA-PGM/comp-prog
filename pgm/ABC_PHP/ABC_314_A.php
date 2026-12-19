<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const pi1 = '3.1415926535897932384626433832795028841971693993751';
const pi2 = '058209749445923078164062862089986280348253421170679';
const two = 2;
const zero = 0;
$N = (int) trim($line);
echo substr(pi1 . pi2, zero, $N + two) . PHP_EOL;
exit(0);
