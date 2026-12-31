sub show_value {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show_value($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v" if ref($v);
    return "'$v'";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY';
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref($item) || $item ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $grades, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::numerical_letter_grade($grades); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected " . show_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
