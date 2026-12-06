<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const san = 'san';
const space = ' ';
[$S,] = array_map('strval', explode(space, trim($line)));
echo $S . space . san . PHP_EOL;
exit(0);
