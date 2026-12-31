function test_check(int $c, array $numbers, int $threshold, bool $expected): void
{
    $result = below_threshold($numbers, $threshold);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
