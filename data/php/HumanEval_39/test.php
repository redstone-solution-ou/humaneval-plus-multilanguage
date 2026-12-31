<?php
declare(strict_types=1);

require_once __DIR__ . "/solution.php";

function test_check(int $c, int $n, int $expected): void
{
    $result = prime_fib($n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}

function hep_chunk_0000(): void {
    test_check(0, 1, 2);
    echo "ok 0 HEP_OK_TOKEN\n";
    test_check(1, 2, 3);
    echo "ok 1 HEP_OK_TOKEN\n";
    test_check(2, 3, 5);
    echo "ok 2 HEP_OK_TOKEN\n";
    test_check(3, 4, 13);
    echo "ok 3 HEP_OK_TOKEN\n";
    test_check(4, 5, 89);
    echo "ok 4 HEP_OK_TOKEN\n";
    test_check(5, 6, 233);
    echo "ok 5 HEP_OK_TOKEN\n";
    test_check(6, 7, 1597);
    echo "ok 6 HEP_OK_TOKEN\n";
    test_check(7, 8, 28657);
    echo "ok 7 HEP_OK_TOKEN\n";
    test_check(8, 9, 514229);
    echo "ok 8 HEP_OK_TOKEN\n";
    test_check(9, 10, 433494437);
    echo "ok 9 HEP_OK_TOKEN\n";
    test_check(10, 11, 2971215073);
    echo "ok 10 HEP_OK_TOKEN\n";
    test_check(11, 12, 99194853094755497);
    echo "ok 11 HEP_OK_TOKEN\n";
}

hep_chunk_0000();
echo "OK\n";
