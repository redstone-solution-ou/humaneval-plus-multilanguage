<?php
declare(strict_types=1);

require_once __DIR__ . "/solution.php";

function test_check(int $c, int $n, int $expected): void
{
    $result = car_race_collision($n);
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
    test_check(0, 2, 4);
    echo "ok 0 HEP_OK_TOKEN\n";
    test_check(1, 3, 9);
    echo "ok 1 HEP_OK_TOKEN\n";
    test_check(2, 4, 16);
    echo "ok 2 HEP_OK_TOKEN\n";
    test_check(3, 8, 64);
    echo "ok 3 HEP_OK_TOKEN\n";
    test_check(4, 10, 100);
    echo "ok 4 HEP_OK_TOKEN\n";
    test_check(5, 5, 25);
    echo "ok 5 HEP_OK_TOKEN\n";
    test_check(6, 6, 36);
    echo "ok 6 HEP_OK_TOKEN\n";
    test_check(7, 12, 144);
    echo "ok 7 HEP_OK_TOKEN\n";
    test_check(8, 15, 225);
    echo "ok 8 HEP_OK_TOKEN\n";
    test_check(9, 20, 400);
    echo "ok 9 HEP_OK_TOKEN\n";
    test_check(10, 1, 1);
    echo "ok 10 HEP_OK_TOKEN\n";
    test_check(11, 25, 625);
    echo "ok 11 HEP_OK_TOKEN\n";
    test_check(12, 7, 49);
    echo "ok 12 HEP_OK_TOKEN\n";
    test_check(13, 100, 10000);
    echo "ok 13 HEP_OK_TOKEN\n";
    test_check(14, 500, 250000);
    echo "ok 14 HEP_OK_TOKEN\n";
    test_check(15, 24, 576);
    echo "ok 15 HEP_OK_TOKEN\n";
    test_check(16, 101, 10201);
    echo "ok 16 HEP_OK_TOKEN\n";
    test_check(17, 14, 196);
    echo "ok 17 HEP_OK_TOKEN\n";
    test_check(18, 99, 9801);
    echo "ok 18 HEP_OK_TOKEN\n";
    test_check(19, 23, 529);
    echo "ok 19 HEP_OK_TOKEN\n";
    test_check(20, 19, 361);
    echo "ok 20 HEP_OK_TOKEN\n";
    test_check(21, 47, 2209);
    echo "ok 21 HEP_OK_TOKEN\n";
    test_check(22, 48, 2304);
    echo "ok 22 HEP_OK_TOKEN\n";
    test_check(23, 46, 2116);
    echo "ok 23 HEP_OK_TOKEN\n";
    test_check(24, 26, 676);
    echo "ok 24 HEP_OK_TOKEN\n";
    test_check(25, 499, 249001);
    echo "ok 25 HEP_OK_TOKEN\n";
    test_check(26, 27, 729);
    echo "ok 26 HEP_OK_TOKEN\n";
    test_check(27, 98, 9604);
    echo "ok 27 HEP_OK_TOKEN\n";
    test_check(28, 28, 784);
    echo "ok 28 HEP_OK_TOKEN\n";
    test_check(29, 18, 324);
    echo "ok 29 HEP_OK_TOKEN\n";
    test_check(30, 45, 2025);
    echo "ok 30 HEP_OK_TOKEN\n";
    test_check(31, 498, 248004);
    echo "ok 31 HEP_OK_TOKEN\n";
    test_check(32, 13, 169);
    echo "ok 32 HEP_OK_TOKEN\n";
    test_check(33, 102, 10404);
    echo "ok 33 HEP_OK_TOKEN\n";
    test_check(34, 11, 121);
    echo "ok 34 HEP_OK_TOKEN\n";
    test_check(35, 17, 289);
    echo "ok 35 HEP_OK_TOKEN\n";
    test_check(36, 501, 251001);
    echo "ok 36 HEP_OK_TOKEN\n";
    test_check(37, 68, 4624);
    echo "ok 37 HEP_OK_TOKEN\n";
    test_check(38, 21, 441);
    echo "ok 38 HEP_OK_TOKEN\n";
    test_check(39, 30, 900);
    echo "ok 39 HEP_OK_TOKEN\n";
    test_check(40, 10000, 100000000);
    echo "ok 40 HEP_OK_TOKEN\n";
    test_check(41, 987654, 975460423716);
    echo "ok 41 HEP_OK_TOKEN\n";
    test_check(42, 1000, 1000000);
    echo "ok 42 HEP_OK_TOKEN\n";
    test_check(43, 1002, 1004004);
    echo "ok 43 HEP_OK_TOKEN\n";
    test_check(44, 97, 9409);
    echo "ok 44 HEP_OK_TOKEN\n";
    test_check(45, 9999, 99980001);
    echo "ok 45 HEP_OK_TOKEN\n";
    test_check(46, 987653, 975458448409);
    echo "ok 46 HEP_OK_TOKEN\n";
    test_check(47, 22, 484);
    echo "ok 47 HEP_OK_TOKEN\n";
    test_check(48, 29, 841);
    echo "ok 48 HEP_OK_TOKEN\n";
    test_check(49, 10001, 100020001);
    echo "ok 49 HEP_OK_TOKEN\n";
}

function hep_chunk_0001(): void {
    test_check(50, 16, 256);
    echo "ok 50 HEP_OK_TOKEN\n";
    test_check(51, 31, 961);
    echo "ok 51 HEP_OK_TOKEN\n";
    test_check(52, 9998, 99960004);
    echo "ok 52 HEP_OK_TOKEN\n";
    test_check(53, 89, 7921);
    echo "ok 53 HEP_OK_TOKEN\n";
    test_check(54, 44, 1936);
    echo "ok 54 HEP_OK_TOKEN\n";
    test_check(55, 9997, 99940009);
    echo "ok 55 HEP_OK_TOKEN\n";
    test_check(56, 1003, 1006009);
    echo "ok 56 HEP_OK_TOKEN\n";
    test_check(57, 83, 6889);
    echo "ok 57 HEP_OK_TOKEN\n";
    test_check(58, 43, 1849);
    echo "ok 58 HEP_OK_TOKEN\n";
    test_check(59, 84, 7056);
    echo "ok 59 HEP_OK_TOKEN\n";
    test_check(60, 100000, 10000000000);
    echo "ok 60 HEP_OK_TOKEN\n";
    test_check(61, 1000000000, 1000000000000000000);
    echo "ok 61 HEP_OK_TOKEN\n";
    test_check(62, 59, 3481);
    echo "ok 62 HEP_OK_TOKEN\n";
    test_check(63, 58, 3364);
    echo "ok 63 HEP_OK_TOKEN\n";
    test_check(64, 999, 998001);
    echo "ok 64 HEP_OK_TOKEN\n";
    test_check(65, 987652, 975456473104);
    echo "ok 65 HEP_OK_TOKEN\n";
    test_check(66, 998, 996004);
    echo "ok 66 HEP_OK_TOKEN\n";
    test_check(67, 57, 3249);
    echo "ok 67 HEP_OK_TOKEN\n";
    test_check(68, 997, 994009);
    echo "ok 68 HEP_OK_TOKEN\n";
    test_check(69, 996, 992016);
    echo "ok 69 HEP_OK_TOKEN\n";
    test_check(70, 56, 3136);
    echo "ok 70 HEP_OK_TOKEN\n";
    test_check(71, 9, 81);
    echo "ok 71 HEP_OK_TOKEN\n";
    test_check(72, 55, 3025);
    echo "ok 72 HEP_OK_TOKEN\n";
    test_check(73, 92, 8464);
    echo "ok 73 HEP_OK_TOKEN\n";
    test_check(74, 50, 2500);
    echo "ok 74 HEP_OK_TOKEN\n";
    test_check(75, 42, 1764);
    echo "ok 75 HEP_OK_TOKEN\n";
    test_check(76, 54, 2916);
    echo "ok 76 HEP_OK_TOKEN\n";
    test_check(77, 53, 2809);
    echo "ok 77 HEP_OK_TOKEN\n";
    test_check(78, 87, 7569);
    echo "ok 78 HEP_OK_TOKEN\n";
}

hep_chunk_0000();
hep_chunk_0001();
echo "OK\n";
