function test_check(int $c, int $a, bool $expected): void
{
    $result = is_multiply_prime($a);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: is_multiply_prime($a) returned " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
