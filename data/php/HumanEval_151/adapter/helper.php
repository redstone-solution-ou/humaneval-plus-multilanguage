function test_check(int $c, array $numbers, int $expected): void
{
    $result = double_the_difference($numbers);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
