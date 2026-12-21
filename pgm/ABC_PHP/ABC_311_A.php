<?php
$stream = fopen('php://stdin', 'r');
fgets($stream);
$line = fgets($stream);
fclose($stream);
const one = 1;
const three = 3;
const zero = 0;
$S = str_split(trim($line), one);
$cnt = count($S);
$seen = [];
for ($i = zero; $i < $cnt; $i++) {
    $seen[$S[$i]] = true;
    if (count($seen) === three) {
        echo ($i + one) . PHP_EOL;
        break;
    }
}
exit(0);
