function test_check(int $c, \BcMath\Number $decimal, string $expected): void
{
    $result = decimal_to_binary($decimal);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
