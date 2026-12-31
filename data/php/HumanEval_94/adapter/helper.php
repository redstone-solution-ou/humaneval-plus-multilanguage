function test_check(int $c, array $lst, int $expected): void
{
    $result = skjkasdkd($lst);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
