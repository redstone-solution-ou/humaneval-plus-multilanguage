sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    my $s = "$v";
    $s =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$s\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref($item) || $item ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $words, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::sorted_list_sum($words); 1 }) {
        my $err = show($@);
        fail("case $c: died with $err, expected " . show($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
