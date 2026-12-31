sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::fibfib($n);
    my $got_text = defined $got ? "$got" : "undef";
    if ($got_text ne "$expected") {
        fail("case $c: fibfib($n) returned $got_text, expected $expected");
    }
    return;
}
