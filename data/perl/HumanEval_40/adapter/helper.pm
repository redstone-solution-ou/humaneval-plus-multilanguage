sub show_bool {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return "a reference ($value)" if ref $value;
    return $value ? "true ($value)" : "false ('$value')";
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $input = '[' . join(', ', @$numbers) . ']';
    my $got = Solution::triples_sum_to_zero($numbers);
    # Any plain true or false value of Perl is a valid boolean result.
    if (ref $got || (!!$got ne !!$expected)) {
        fail("case $c: triples_sum_to_zero($input) returned "
            . show_bool($got) . ", expected " . ($expected ? 'true' : 'false'));
    }
    return;
}
