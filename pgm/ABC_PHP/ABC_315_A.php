<?php
$stream = fopen('php://stdin', 'r');
$line = fgets($stream);
fclose($stream);
const a = 'a';
const e = 'e';
const i = 'i';
const o = 'o';
const u = 'u';
const l_brack = '[';
const r_brack = ']';
const slash = '/';
const blank   = '';
$S = trim($line);
$vowels = a . e . i . o . u;
$pattern = slash . l_brack . $vowels . r_brack . slash;
echo preg_replace($pattern, blank, $S) . PHP_EOL;
exit(0);
