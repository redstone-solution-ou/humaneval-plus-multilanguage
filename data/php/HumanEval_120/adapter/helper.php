function test_check(int $c, array $arr, int $k, array $expected): void
{
    $result = maximum($arr, $k);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
