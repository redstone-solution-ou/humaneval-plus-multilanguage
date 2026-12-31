sub check {
    my ($c, $n, $m, $expected) = @_;
    my $got = Solution::rounded_avg($n, $m);
    return if defined $got && !ref $got && $got eq $expected;
    my $shown = defined $got ? "\"$got\"" : "undef";
    fail("case $c: rounded_avg($n, $m) returned $shown, expected \"$expected\"");
    return;
}
