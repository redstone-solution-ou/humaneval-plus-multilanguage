function test_show(string $value): string
{
    $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

    return $json === false ? var_export($value, true) : $json;
}

function test_check(int $c, string $s, string $expected): void
{
    try {
        $result = anti_shuffle($s);
    } catch (\Throwable $e) {
        fwrite(STDERR, "case $c: anti_shuffle(" . test_show($s) . ") threw "
            . get_class($e) . ": " . $e->getMessage()
            . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
    if ($result !== $expected) {
        fwrite(STDERR, "case $c: anti_shuffle(" . test_show($s) . ") returned "
            . test_show($result) . ", expected " . test_show($expected) . "\n");
        exit(1);
    }
}
