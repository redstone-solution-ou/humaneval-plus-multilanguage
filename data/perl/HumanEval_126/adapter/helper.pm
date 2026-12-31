sub show_bool {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return "$value" if ref $value;
    return $value ? 'true' : 'false';
}

sub check {
    my ($c, $lst, $expected) = @_;
    my $got = Solution::is_sorted($lst);
    if (ref $got || !!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
