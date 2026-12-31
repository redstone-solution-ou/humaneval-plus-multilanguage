<?php
declare(strict_types=1);

require_once __DIR__ . "/solution.php";

function test_check(int $c, int $n, int $expected): void
{
    $result = fib($n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}

function hep_chunk_0000(): void {
    test_check(0, 10, 55);
    echo "ok 0 HEP_OK_TOKEN\n";
    test_check(1, 1, 1);
    echo "ok 1 HEP_OK_TOKEN\n";
    test_check(2, 8, 21);
    echo "ok 2 HEP_OK_TOKEN\n";
    test_check(3, 11, 89);
    echo "ok 3 HEP_OK_TOKEN\n";
    test_check(4, 12, 144);
    echo "ok 4 HEP_OK_TOKEN\n";
    test_check(5, 0, 0);
    echo "ok 5 HEP_OK_TOKEN\n";
    test_check(6, 0, 0);
    echo "ok 6 HEP_OK_TOKEN\n";
    test_check(7, 1, 1);
    echo "ok 7 HEP_OK_TOKEN\n";
    test_check(8, 16, 987);
    echo "ok 8 HEP_OK_TOKEN\n";
    test_check(9, 2, 1);
    echo "ok 9 HEP_OK_TOKEN\n";
    test_check(10, 17, 1597);
    echo "ok 10 HEP_OK_TOKEN\n";
    test_check(11, 15, 610);
    echo "ok 11 HEP_OK_TOKEN\n";
    test_check(12, 14, 377);
    echo "ok 12 HEP_OK_TOKEN\n";
    test_check(13, 63, 6557470319842);
    echo "ok 13 HEP_OK_TOKEN\n";
    test_check(14, 64, 10610209857723);
    echo "ok 14 HEP_OK_TOKEN\n";
    test_check(15, 13, 233);
    echo "ok 15 HEP_OK_TOKEN\n";
    test_check(16, 3, 2);
    echo "ok 16 HEP_OK_TOKEN\n";
    test_check(17, 71, 308061521170129);
    echo "ok 17 HEP_OK_TOKEN\n";
    test_check(18, 72, 498454011879264);
    echo "ok 18 HEP_OK_TOKEN\n";
    test_check(19, 70, 190392490709135);
    echo "ok 19 HEP_OK_TOKEN\n";
    test_check(20, 35, 9227465);
    echo "ok 20 HEP_OK_TOKEN\n";
    test_check(21, 62, 4052739537881);
    echo "ok 21 HEP_OK_TOKEN\n";
    test_check(22, 69, 117669030460994);
    echo "ok 22 HEP_OK_TOKEN\n";
    test_check(23, 36, 14930352);
    echo "ok 23 HEP_OK_TOKEN\n";
    test_check(24, 34, 5702887);
    echo "ok 24 HEP_OK_TOKEN\n";
    test_check(25, 61, 2504730781961);
    echo "ok 25 HEP_OK_TOKEN\n";
    test_check(26, 67, 44945570212853);
    echo "ok 26 HEP_OK_TOKEN\n";
    test_check(27, 4, 3);
    echo "ok 27 HEP_OK_TOKEN\n";
    test_check(28, 5, 5);
    echo "ok 28 HEP_OK_TOKEN\n";
    test_check(29, 66, 27777890035288);
    echo "ok 29 HEP_OK_TOKEN\n";
    test_check(30, 65, 17167680177565);
    echo "ok 30 HEP_OK_TOKEN\n";
    test_check(31, 74, 1304969544928657);
    echo "ok 31 HEP_OK_TOKEN\n";
    test_check(32, 73, 806515533049393);
    echo "ok 32 HEP_OK_TOKEN\n";
    test_check(33, 75, 2111485077978050);
    echo "ok 33 HEP_OK_TOKEN\n";
    test_check(34, 44, 701408733);
    echo "ok 34 HEP_OK_TOKEN\n";
    test_check(35, 28, 317811);
    echo "ok 35 HEP_OK_TOKEN\n";
    test_check(36, 18, 2584);
    echo "ok 36 HEP_OK_TOKEN\n";
    test_check(37, 6, 8);
    echo "ok 37 HEP_OK_TOKEN\n";
    test_check(38, 45, 1134903170);
    echo "ok 38 HEP_OK_TOKEN\n";
    test_check(39, 68, 72723460248141);
    echo "ok 39 HEP_OK_TOKEN\n";
    test_check(40, 29, 514229);
    echo "ok 40 HEP_OK_TOKEN\n";
    test_check(41, 7, 13);
    echo "ok 41 HEP_OK_TOKEN\n";
    test_check(42, 27, 196418);
    echo "ok 42 HEP_OK_TOKEN\n";
    test_check(43, 86, 420196140727489673);
    echo "ok 43 HEP_OK_TOKEN\n";
    test_check(44, 60, 1548008755920);
    echo "ok 44 HEP_OK_TOKEN\n";
}

hep_chunk_0000();
echo "OK\n";
