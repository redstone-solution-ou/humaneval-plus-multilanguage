sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return "$v" if ref $v;
    my $text = $v;
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $s, $expected) = @_;
    my $result;
    my $ok = eval { $result = Solution::encrypt($s); 1 };
    if (!$ok) {
        my $error = show($@);
        fail("case $c: died with $error, expected " . show($expected));
        return;
    }
    if (!defined($result) || ref($result) || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
