sub check {
    my ($c, $string, $expected) = @_;
    my $result;
    if (!eval { $result = Solution::count_distinct_characters($string); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected $expected");
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        my $shown = defined $result ? "'$result'" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
