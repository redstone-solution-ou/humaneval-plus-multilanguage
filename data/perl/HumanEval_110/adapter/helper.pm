sub check {
    my ($c, $lst1, $lst2, $expected) = @_;
    my $result = eval { Solution::exchange($lst1, $lst2) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with \"$err\", expected \"$expected\"");
        return;
    }
    return if defined $result && !ref $result && $result eq $expected;
    my $shown = defined $result ? "\"$result\"" : "undef";
    fail("case $c: got $shown, expected \"$expected\"");
    return;
}
