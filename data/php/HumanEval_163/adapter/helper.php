function test_check(int $c, int $a, int $b, array $expected): void
{
    try {
        $result = generate_integers($a, $b);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: generate_integers($a, $b) threw " . get_class($e) . ": " . $e->getMessage()
            . ", expected " . json_encode($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: generate_integers($a, $b) returned " . var_export($result, true)
            . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
