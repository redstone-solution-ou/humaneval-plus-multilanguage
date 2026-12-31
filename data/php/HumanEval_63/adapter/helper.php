function test_check(int $c, int $n, string $expected): void
{
    $result = (string) fibfib($n);
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: got $result, expected $expected\n");
        exit(1);
    }
}
