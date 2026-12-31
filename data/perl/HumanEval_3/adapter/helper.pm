sub check {
    my ($c, $operations, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::below_zero($operations); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . ($expected ? "true" : "false"));
        return;
    }
    if (!!$got ne !!$expected) {
        my $shown = defined $got ? "'$got'" : "undef";
        fail("case $c: got $shown (" . ($got ? "true" : "false") . "), expected "
            . ($expected ? "true" : "false"));
    }
    return;
}
