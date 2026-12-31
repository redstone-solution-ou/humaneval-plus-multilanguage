sub show_bool {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return "$value" if ref $value;
    return $value ? 'true' : 'false';
}

sub check {
    my ($c, $numbers, $threshold, $expected) = @_;
    my $got;
    my $ok = eval {
        $got = Solution::has_close_elements($numbers, $threshold);
        1;
    };
    if (!$ok) {
        my $error = defined $@ ? "$@" : 'unknown error';
        chomp $error;
        fail("case $c: died with \"$error\", expected " . show_bool($expected));
        return;
    }
    if (ref $got || !!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
