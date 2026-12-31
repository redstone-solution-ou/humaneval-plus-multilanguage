sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref $v eq 'ARRAY';
    my $text = "$v";
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return '"' . $text . '"';
}

sub same_words {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref $got->[$i];
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $s, $n, $expected) = @_;
    my $got = Solution::select_words($s, $n);
    return if same_words($got, $expected);
    fail("case $c: got " . show($got) . ", expected " . show($expected));
    return;
}
