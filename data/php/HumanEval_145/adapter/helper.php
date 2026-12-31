function test_check(int $c, array $nums, array $expected): void
{
    $result = order_by_points($nums);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got " . var_export($result, true) . ", expected " . var_export($expected, true) . "\n");
        exit(1);
    }
}
