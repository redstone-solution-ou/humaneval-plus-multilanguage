function test_check(int $c, array $rows, int $x, array $expected): void
{
    $result = get_row($rows, $x);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
