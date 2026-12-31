function test_check(int $c, string $date, bool $expected): void
{
    $result = valid_date($date);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
