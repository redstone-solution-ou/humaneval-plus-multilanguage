sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return "$value" if ref $value;
    my $text = "$value";
    $text =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$text\"";
}

sub check {
    my ($c, $message, $expected) = @_;
    my $result = eval { Solution::encode($message) };
    if (my $error = $@) {
        fail("case $c: died with " . show("$error") . ", expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
