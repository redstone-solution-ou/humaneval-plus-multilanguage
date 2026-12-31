sub check {
    my ($c, $n, $expected) = @_;
    my $result = Solution::fizz_buzz($n);
    my $shown = !defined $result ? 'undef' : ref $result ? ref $result : "'$result'";
    if (!defined $result || ref $result || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: fizz_buzz($n) returned $shown, expected $expected");
    }
    return;
}
