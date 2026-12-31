sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $brackets, $expected) = @_;
    my $got = Solution::correct_bracketing($brackets);
    if (!!$got ne !!$expected) {
        fail("case $c: got " . show_bool($got) . ", expected " . show_bool($expected));
    }
    return;
}
