function test_check(int $c, array $numbers, bool $expected): void
{
    $result = monotonic($numbers);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
