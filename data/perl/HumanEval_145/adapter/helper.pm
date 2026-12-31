sub format_value {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref $got->[$i];
        return 0 if "$got->[$i]" ne "$expected->[$i]";
    }
    return 1;
}

sub check {
    my ($c, $nums, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::order_by_points($nums); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with: $error, expected " . format_value($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
