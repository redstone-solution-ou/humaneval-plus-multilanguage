sub format_value {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { format_value($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless defined $got->[$i] && !ref $got->[$i];
        return 0 unless $got->[$i] eq $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $arr, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::sort_array($arr); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected " . format_value($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
