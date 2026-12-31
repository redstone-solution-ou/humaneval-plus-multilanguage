sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::is_multiply_prime($n);
    if (!!$got ne !!$expected) {
        fail("case $c: is_multiply_prime($n) returned " . show_bool($got)
            . ", expected " . show_bool($expected));
    }
    return;
}
