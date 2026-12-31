use strict;
use warnings;
use utf8;
use lib ".";
use Test::More;
use Solution;

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::prime_fib($n);
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "$got" : "undef";
        fail("case $c: prime_fib($n) returned $shown, expected $expected");
    }
    return;
}

sub hep_chunk_0000 {
    check(0, 1, 2);
    print "ok 0 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(1, 2, 3);
    print "ok 1 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(2, 3, 5);
    print "ok 2 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(3, 4, 13);
    print "ok 3 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(4, 5, 89);
    print "ok 4 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(5, 6, 233);
    print "ok 5 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(6, 7, 1597);
    print "ok 6 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(7, 8, 28657);
    print "ok 7 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(8, 9, 514229);
    print "ok 8 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(9, 10, 433494437);
    print "ok 9 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(10, 11, 2971215073);
    print "ok 10 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(11, 12, 99194853094755497);
    print "ok 11 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
}

hep_chunk_0000();
pass("all cases");
done_testing();
