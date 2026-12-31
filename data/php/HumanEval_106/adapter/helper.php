/**
 * @param list<string> $expected
 */
function test_check(int $c, int $n, array $expected): void
{
    $result = f($n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: f($n) returned " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
