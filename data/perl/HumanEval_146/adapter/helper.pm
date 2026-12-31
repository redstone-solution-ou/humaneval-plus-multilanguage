sub check {
    my ($c, $nums, $expected) = @_;
    my $input = join(', ', @$nums);
    my $got = eval { Solution::special_filter($nums) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: special_filter([$input]) died: $err, expected $expected");
        return;
    }
    my $shown = defined $got ? $got : 'undef';
    if (!defined $got || ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        fail("case $c: special_filter([$input]) returned $shown, expected $expected");
    }
    return;
}
