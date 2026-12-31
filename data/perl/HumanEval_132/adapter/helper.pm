sub show_bool {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return $value ? "true ($value)" : "false ($value)";
}

sub check {
    my ($c, $string, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::is_nested($string); 1 }) {
        my $error = $@;
        fail("case $c: died: $error, expected " . show_bool($expected));
        return;
    }
    if (!!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
