sub show_str {
    my ($v) = @_;
    return 'undef' unless defined $v;
    my $text = "$v";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $s, $expected) = @_;
    my $result = Solution::decode_shift($s);
    if (!defined($result) || ref($result) || $result ne $expected) {
        fail("case $c: got " . show_str($result) . ", expected " . show_str($expected));
    }
    return;
}
