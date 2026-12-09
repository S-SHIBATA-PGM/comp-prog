<?php
$stream = fopen('php://stdin', 'r');
fgets($stream);
$line = fgets($stream);
fclose($stream);
const ABC = 'ABC';
const one = 1;
$S = trim($line);
$pos = strpos($S, ABC);
echo ($pos !== false ? $pos + one : -one) . PHP_EOL;
exit(0);
