sub show_bool {
    my ($value) = @_;
    return "undef" if !defined $value;
    return "$value" if ref $value;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $q, $w, $expected) = @_;
    my $got;
    my $lived = eval { $got = Solution::will_it_fly($q, $w); 1 };
    if (!$lived) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . show_bool($expected));
        return;
    }
    if (ref $got || (!!$got) ne (!!$expected)) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
