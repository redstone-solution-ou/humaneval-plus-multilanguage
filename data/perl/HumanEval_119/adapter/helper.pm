sub check {
    my ($c, $lst, $expected) = @_;
    my $input = join ', ', map { "'$_'" } @$lst;
    my $got = Solution::match_parens($lst);
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "'$got'" : 'undef';
        fail("case $c: match_parens([$input]) returned $shown, expected '$expected'");
    }
    return;
}
