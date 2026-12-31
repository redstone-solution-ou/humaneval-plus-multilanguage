# Formats a value as printable ASCII for the failure messages.
sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7E]|["\\\$\@])/sprintf('\\x{%X}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $text, $expected) = @_;
    my $result = Solution::fix_spaces($text);
    return if defined $result && !ref $result && $result eq $expected;
    fail("case $c: got " . show($result) . ", expected " . show($expected));
    return;
}
