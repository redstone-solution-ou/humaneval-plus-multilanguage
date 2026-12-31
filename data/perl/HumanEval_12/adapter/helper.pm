sub show {
    my ($value) = @_;
    return 'undef' if !defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return ref($value) ? $text : "\"$text\"";
}

sub check {
    my ($c, $strings, $expected) = @_;
    my $got = Solution::longest($strings);
    my $same;
    if (defined $expected) {
        $same = defined($got) && !ref($got) && $got eq $expected;
    }
    else {
        $same = !defined($got);
    }
    if (!$same) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
