function test_check(int $c, array $arr, int $expected): void
{
    $result = smallest_change($arr);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
