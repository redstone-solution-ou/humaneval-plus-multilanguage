function test_same(array $result, array $expected): bool
{
    if (!array_is_list($result) || count($result) !== count($expected)) {
        return false;
    }
    foreach ($expected as $i => $e) {
        $r = $result[$i];
        if (!is_int($r) && !is_float($r)) {
            return false;
        }
        if (!(abs($r - $e) <= 1e-06 + 1e-7 * abs($e))) {
            return false;
        }
    }
    return true;
}

function test_show(array $value): string
{
    return (string) json_encode($value, JSON_PRESERVE_ZERO_FRACTION | JSON_PARTIAL_OUTPUT_ON_ERROR);
}

function test_check(int $c, int $n, array $expected): void
{
    $result = tri($n);
    if (!test_same($result, $expected)) {
        fwrite(STDERR, "case $c: got " . test_show($result) . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
}
