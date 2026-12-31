function test_check(int $c, int $n, int $expected): void
{
    try {
        $result = largest_prime_factor($n);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: largest_prime_factor($n) threw " . get_class($e) . ": " . $e->getMessage() . ", expected $expected\n");
        exit(1);
    }

    if ($result !== $expected) {
        fwrite(STDERR, "case $c: largest_prime_factor($n) returned " . var_export($result, true) . ", expected $expected\n");
        exit(1);
    }
}
