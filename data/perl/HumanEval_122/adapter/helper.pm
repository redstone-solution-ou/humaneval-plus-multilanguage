sub check {
    my ($c, $arr, $k, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::add_elements($arr, $k); 1 }) {
        my $err = defined $@ ? $@ : 'unknown error';
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    if (!defined $got || ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
