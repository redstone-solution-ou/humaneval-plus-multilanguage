function test_check(int $c, array $q, int $w, bool $expected): void
{
    $result = will_it_fly($q, $w);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
