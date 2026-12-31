sub check {
    my ($c, $x, $base, $expected) = @_;
    my $result;
    if (!eval { $result = Solution::change_base($x, $base); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected \"$expected\"");
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        my $shown = defined $result ? "\"$result\"" : "undef";
        fail("case $c: got $shown, expected \"$expected\"");
    }
    return;
}
