function test_check(int $c, int $a, bool $expected): void
{
    $result = is_cube($a);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: is_cube($a) returned " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
