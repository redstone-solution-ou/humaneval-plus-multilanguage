sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $date, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::valid_date($date); 1 }) {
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
