function test_check(int $c, array $grid, int $capacity, int $expected): void
{
    $result = max_fill($grid, $capacity);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
