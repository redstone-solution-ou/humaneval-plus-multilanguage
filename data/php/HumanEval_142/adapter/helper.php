function test_check(int $c, array $numbers, string $expected): void
{
    $result = sum_squares($numbers);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
