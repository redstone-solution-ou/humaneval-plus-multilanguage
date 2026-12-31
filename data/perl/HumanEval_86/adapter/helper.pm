sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    my $text = "$v";
    $text =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $s, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::anti_shuffle($s); 1 };
    if (!$ok) {
        my $err = show($@);
        fail("case $c: died with $err, expected " . show($expected));
        return;
    }
    if (!defined $got || ref $got || $got ne $expected) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
