function test_check(int $c, string $x, string $n, bool $expected): void
{
    $result = simplify($x, $n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
