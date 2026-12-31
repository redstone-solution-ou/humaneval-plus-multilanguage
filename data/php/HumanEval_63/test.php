<?php
declare(strict_types=1);

require_once __DIR__ . "/solution.php";

function test_check(int $c, int $n, string $expected): void
{
    $result = (string) fibfib($n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got $result, expected $expected\n");
        exit(1);
    }
}

function hep_chunk_0000(): void {
    test_check(0, 2, "1");
    echo "ok 0 HEP_OK_TOKEN\n";
    test_check(1, 1, "0");
    echo "ok 1 HEP_OK_TOKEN\n";
    test_check(2, 5, "4");
    echo "ok 2 HEP_OK_TOKEN\n";
    test_check(3, 8, "24");
    echo "ok 3 HEP_OK_TOKEN\n";
    test_check(4, 10, "81");
    echo "ok 4 HEP_OK_TOKEN\n";
    test_check(5, 12, "274");
    echo "ok 5 HEP_OK_TOKEN\n";
    test_check(6, 14, "927");
    echo "ok 6 HEP_OK_TOKEN\n";
    test_check(7, 20, "35890");
    echo "ok 7 HEP_OK_TOKEN\n";
    test_check(8, 0, "0");
    echo "ok 8 HEP_OK_TOKEN\n";
    test_check(9, 15, "1705");
    echo "ok 9 HEP_OK_TOKEN\n";
    test_check(10, 23, "223317");
    echo "ok 10 HEP_OK_TOKEN\n";
    test_check(11, 21, "66012");
    echo "ok 11 HEP_OK_TOKEN\n";
    test_check(12, 25, "755476");
    echo "ok 12 HEP_OK_TOKEN\n";
    test_check(13, 13, "504");
    echo "ok 13 HEP_OK_TOKEN\n";
    test_check(14, 19, "19513");
    echo "ok 14 HEP_OK_TOKEN\n";
    test_check(15, 57, "222332455004452");
    echo "ok 15 HEP_OK_TOKEN\n";
    test_check(16, 22, "121415");
    echo "ok 16 HEP_OK_TOKEN\n";
    test_check(17, 24, "410744");
    echo "ok 17 HEP_OK_TOKEN\n";
    test_check(18, 56, "120879712950776");
    echo "ok 18 HEP_OK_TOKEN\n";
    test_check(19, 18, "10609");
    echo "ok 19 HEP_OK_TOKEN\n";
    test_check(20, 0, "0");
    echo "ok 20 HEP_OK_TOKEN\n";
    test_check(21, 1, "0");
    echo "ok 21 HEP_OK_TOKEN\n";
    test_check(22, 58, "408933139743937");
    echo "ok 22 HEP_OK_TOKEN\n";
    test_check(23, 11, "149");
    echo "ok 23 HEP_OK_TOKEN\n";
    test_check(24, 26, "1389537");
    echo "ok 24 HEP_OK_TOKEN\n";
    test_check(25, 60, "1383410902447554");
    echo "ok 25 HEP_OK_TOKEN\n";
    test_check(26, 4, "2");
    echo "ok 26 HEP_OK_TOKEN\n";
    test_check(27, 59, "752145307699165");
    echo "ok 27 HEP_OK_TOKEN\n";
    test_check(28, 16, "3136");
    echo "ok 28 HEP_OK_TOKEN\n";
    test_check(29, 27, "2555757");
    echo "ok 29 HEP_OK_TOKEN\n";
    test_check(30, 28, "4700770");
    echo "ok 30 HEP_OK_TOKEN\n";
    test_check(31, 3, "1");
    echo "ok 31 HEP_OK_TOKEN\n";
    test_check(32, 17, "5768");
    echo "ok 32 HEP_OK_TOKEN\n";
    test_check(33, 61, "2544489349890656");
    echo "ok 33 HEP_OK_TOKEN\n";
    test_check(34, 62, "4680045560037375");
    echo "ok 34 HEP_OK_TOKEN\n";
    test_check(35, 29, "8646064");
    echo "ok 35 HEP_OK_TOKEN\n";
    test_check(36, 30, "15902591");
    echo "ok 36 HEP_OK_TOKEN\n";
    test_check(37, 31, "29249425");
    echo "ok 37 HEP_OK_TOKEN\n";
    test_check(38, 32, "53798080");
    echo "ok 38 HEP_OK_TOKEN\n";
    test_check(39, 48, "922906855808");
    echo "ok 39 HEP_OK_TOKEN\n";
    test_check(40, 47, "501774317241");
    echo "ok 40 HEP_OK_TOKEN\n";
    test_check(41, 46, "272809183135");
    echo "ok 41 HEP_OK_TOKEN\n";
    test_check(42, 55, "65720971788709");
    echo "ok 42 HEP_OK_TOKEN\n";
    test_check(43, 49, "1697490356184");
    echo "ok 43 HEP_OK_TOKEN\n";
    test_check(44, 50, "3122171529233");
    echo "ok 44 HEP_OK_TOKEN\n";
    test_check(45, 51, "5742568741225");
    echo "ok 45 HEP_OK_TOKEN\n";
    test_check(46, 52, "10562230626642");
    echo "ok 46 HEP_OK_TOKEN\n";
    test_check(47, 53, "19426970897100");
    echo "ok 47 HEP_OK_TOKEN\n";
    test_check(48, 54, "35731770264967");
    echo "ok 48 HEP_OK_TOKEN\n";
    test_check(49, 33, "98950096");
    echo "ok 49 HEP_OK_TOKEN\n";
}

function hep_chunk_0001(): void {
    test_check(50, 73, "3814116544533214284");
    echo "ok 50 HEP_OK_TOKEN\n";
    test_check(51, 34, "181997601");
    echo "ok 51 HEP_OK_TOKEN\n";
    test_check(52, 63, "8607945812375585");
    echo "ok 52 HEP_OK_TOKEN\n";
    test_check(53, 45, "148323355432");
    echo "ok 53 HEP_OK_TOKEN\n";
    test_check(54, 72, "2073693258389777176");
    echo "ok 54 HEP_OK_TOKEN\n";
    test_check(55, 98, "15762679542071167858843489");
    echo "ok 55 HEP_OK_TOKEN\n";
    test_check(56, 100, "53324762928098149064722658");
    echo "ok 56 HEP_OK_TOKEN\n";
    test_check(57, 97, "8569995677610263592944752");
    echo "ok 57 HEP_OK_TOKEN\n";
    test_check(58, 71, "1127444240280152749");
    echo "ok 58 HEP_OK_TOKEN\n";
    test_check(59, 43, "43844049029");
    echo "ok 59 HEP_OK_TOKEN\n";
    test_check(60, 9, "44");
    echo "ok 60 HEP_OK_TOKEN\n";
    test_check(61, 35, "334745777");
    echo "ok 61 HEP_OK_TOKEN\n";
    test_check(62, 44, "80641778674");
    echo "ok 62 HEP_OK_TOKEN\n";
    test_check(63, 99, "28992087708416717612934417");
    echo "ok 63 HEP_OK_TOKEN\n";
    test_check(64, 102, "180396380815100901214157639");
    echo "ok 64 HEP_OK_TOKEN\n";
}

hep_chunk_0000();
hep_chunk_0001();
echo "OK\n";
