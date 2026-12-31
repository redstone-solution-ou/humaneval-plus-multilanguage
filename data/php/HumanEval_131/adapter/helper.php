function test_check(int $c, \BcMath\Number $n, \BcMath\Number $expected): void
{
    $result = digits($n);
    if ($result->compare($expected) !== 0) {
        fwrite(STDERR, "case $c: got " . (string) $result . ", expected " . (string) $expected . "\n");
        exit(1);
    }
}
