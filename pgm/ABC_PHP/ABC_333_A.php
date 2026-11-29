<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
$sN = trim($line);
$N = (int) $sN;
echo str_repeat($sN, $N) . PHP_EOL;
exit(0);
