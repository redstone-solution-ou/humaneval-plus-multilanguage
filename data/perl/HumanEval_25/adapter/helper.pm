sub format_value {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { format_value($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref $g;
        return 0 if "$g" !~ /\A-?[0-9]+\z/;
        return 0 if $g != $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::factorize($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . format_value($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
