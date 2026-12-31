function test_check(int $c, string $n, array $expected): void
{
    $actual = get_odd_collatz($n);
    if ($actual !== $expected) {
        fwrite(STDERR, "case $c: get_odd_collatz(" . var_export($n, true) . ") returned "
            . json_encode($actual) . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
}
