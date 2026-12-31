sub show_bool {
    my ($value) = @_;
    return $value ? "true" : "false";
}

sub check {
    my ($c, $s, $expected) = @_;
    my $result = Solution::is_happy($s);
    if (!!$result ne !!$expected) {
        fail("case $c: got " . show_bool($result) . ", expected " . show_bool($expected));
    }
    return;
}
