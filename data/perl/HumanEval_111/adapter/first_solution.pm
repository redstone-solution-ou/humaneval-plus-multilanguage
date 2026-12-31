package Solution;

use strict;
use warnings;

use List::Util qw(max);

# histogram($test)
#
# Given a string of letters separated by single spaces, return a hash
# reference that maps the letter with the most repetitions to its count.
# If several letters have the same highest count, return all of them.
# For an empty string, return a reference to an empty hash.
#
# $test is a string of characters (already decoded, not bytes). It can have
# non-ASCII text: a letter is one Unicode code point, not a byte or a UTF-16
# unit. The only separator is the space character (U+0020).
#
# Examples:
#   histogram('a b c')      # { a => 1, b => 1, c => 1 }
#   histogram('a b b a')    # { a => 2, b => 2 }
#   histogram('a b c a b')  # { a => 2, b => 2 }
#   histogram('b b b b a')  # { b => 4 }
#   histogram('')           # {}
sub histogram {
    my ($test) = @_;

    my %count;
    $count{$_}++ for grep { length } split / /, $test;
    return {} unless %count;

    my $most = max(values %count);
    my %result = map { ($_ => $most) } grep { $count{$_} == $most } keys %count;
    return \%result;
}

1;
