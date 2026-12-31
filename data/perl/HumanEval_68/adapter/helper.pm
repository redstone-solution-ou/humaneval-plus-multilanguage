sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref $item || $item ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $arr, $expected) = @_;
    my $got = Solution::pluck($arr);
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
