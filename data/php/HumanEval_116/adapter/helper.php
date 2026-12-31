function test_check(int $c, array $arr, array $expected): void
{
    $result = sort_array($arr);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
