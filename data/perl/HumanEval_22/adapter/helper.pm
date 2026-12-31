sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref $g;
        return 0 if $g ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $values, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::filter_integers($values); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
