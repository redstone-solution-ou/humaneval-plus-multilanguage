function test_check(int $c, array $interval1, array $interval2, string $expected): void
{
    $result = intersection($interval1, $interval2);
    if ($result !== $expected) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . ", expected " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
