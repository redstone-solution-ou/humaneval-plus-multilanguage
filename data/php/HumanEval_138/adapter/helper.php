function test_check(int $c, int $n, bool $expected): void
{
    $result = is_equal_to_sum_even($n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
