function test_check(int $c, array $arr, int $k, int $expected): void
{
    $result = add_elements($arr, $k);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
