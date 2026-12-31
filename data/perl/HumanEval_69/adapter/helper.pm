sub check {
    my ($c, $list, $expected) = @_;
    my $input = join(", ", @$list);
    my $got = eval { Solution::search($list) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: search([$input]) died: $err, expected $expected");
        return;
    }
    if (!defined $got || ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        my $shown = defined $got ? "'$got'" : "undef";
        fail("case $c: search([$input]) returned $shown, expected $expected");
    }
    return;
}
