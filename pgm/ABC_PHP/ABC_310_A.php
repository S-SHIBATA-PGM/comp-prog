<?php
$stream = fopen('php://stdin', 'r');
const space = ' ';
$line = fgets($stream);
[, $P, $Q] = array_map('intval', explode(space, trim($line)));
$line = fgets($stream);
fclose($stream);
$D = array_map('intval', explode(space, trim($line)));
echo min($P, $Q + min($D)) . PHP_EOL;
