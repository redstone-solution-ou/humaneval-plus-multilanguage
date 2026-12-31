function test_check(int $c, array $l1, array $l2, array $expected): void
{
    $result = common($l1, $l2);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
