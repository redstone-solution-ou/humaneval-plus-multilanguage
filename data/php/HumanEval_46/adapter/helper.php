function test_check(int $c, int $n, string $expected): void
{
    $result = fib4($n);
    if ($result->compare(new \BcMath\Number($expected)) !== 0) {
        fwrite(STDERR, "case $c: fib4($n) returned $result, expected $expected\n");
        exit(1);
    }
}
