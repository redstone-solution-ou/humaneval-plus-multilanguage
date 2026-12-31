function test_check(int $c, int $n, string $expected): void
{
    $result = special_factorial($n);
    if ($result->compare(new \BcMath\Number($expected)) !== 0) {
        fwrite(STDERR, "case $c: got " . (string) $result . ", expected $expected\n");
        exit(1);
    }
}
