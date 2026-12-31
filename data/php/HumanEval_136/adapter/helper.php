function test_check(int $c, array $numbers, array $expected): void
{
    $result = largest_smallest_integers($numbers);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
