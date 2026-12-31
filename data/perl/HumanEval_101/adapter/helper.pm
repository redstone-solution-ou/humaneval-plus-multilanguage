sub show_value {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show_value($_) } @$v) . ']' if ref $v eq 'ARRAY';
    my $text = "$v";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub same_words {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref $item || $item ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $s, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::words_string($s); 1 }) {
        my $error = show_value($@);
        fail("case $c: died with $error, expected " . show_value($expected));
        return;
    }
    if (!same_words($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
