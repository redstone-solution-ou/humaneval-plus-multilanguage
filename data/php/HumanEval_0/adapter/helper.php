function test_check(int $c, array $numbers, float $threshold, bool $expected): void
{
    $result = has_close_elements($numbers, $threshold);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
