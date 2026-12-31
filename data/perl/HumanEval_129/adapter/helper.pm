sub show {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return '[' . join(', ', map { show($_) } @$value) . ']' if ref $value eq 'ARRAY';
    return "$value";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref $item;
        return 0 if $item !~ /\A-?[0-9]+\z/ || $item != $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $grid, $k, $expected) = @_;
    my $got = Solution::min_path($grid, $k);
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
