sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $x, $y, $z, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::any_int($x, $y, $z); 1 };
    if (!$ok) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . show_bool($expected));
        return;
    }
    if (!!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
