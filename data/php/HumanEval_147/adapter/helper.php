function test_check(int $c, int $n, int $expected): void
{
    $result = get_max_triples($n);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: get_max_triples($n) returned " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
