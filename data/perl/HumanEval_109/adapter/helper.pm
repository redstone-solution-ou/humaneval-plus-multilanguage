sub show_bool {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return "a reference ($value)" if ref $value;
    return $value ? 'true' : "false ('$value')";
}

sub check {
    my ($c, $arr, $expected) = @_;
    my $got = Solution::move_one_ball($arr);
    if (ref $got || !!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got)
            . ', expected ' . ($expected ? 'true' : 'false'));
    }
    return;
}
