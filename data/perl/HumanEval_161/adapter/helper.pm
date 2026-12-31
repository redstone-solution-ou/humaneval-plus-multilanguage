sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    my $text = "$v";
    $text =~ s/([^\x20-\x7e])/sprintf('\\x{%x}', ord($1))/ge;
    return ref $v ? $text : "\"$text\"";
}

sub check {
    my ($c, $s, $expected) = @_;
    my $got = Solution::solve($s);
    return if defined $got && !ref $got && $got eq $expected;
    fail("case $c: got " . show($got) . ", expected " . show($expected));
    return;
}
