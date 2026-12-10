<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const Yes = 'Yes';
const No = 'No';
const one = 1;
const zero = 0;
$N = trim($line);
$rawDigits = str_split(trim($N), one);
$digits = array_map('intval', $rawDigits);
$digitCount = count($digits);
$isStrictlyDecreasing = true;
for ($i = zero; $i < $digitCount - one; $i++) {
    if ($digits[$i] <= $digits[$i + one]) {
        $isStrictlyDecreasing = false;
        break;
    }
}
echo ($isStrictlyDecreasing ? Yes : No) . PHP_EOL;
exit(0);
